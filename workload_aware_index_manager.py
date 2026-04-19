import argparse
import itertools
import os
import re
from collections import Counter, defaultdict
from dataclasses import dataclass
from typing import Dict, List, Sequence, Tuple

import mysql.connector
from dotenv import load_dotenv


SQL_COMMENT_BLOCK = re.compile(r"/\*.*?\*/", re.S)
SQL_COMMENT_LINE = re.compile(r"--.*?$|#.*?$", re.M)
FROM_JOIN_RE = re.compile(
    r"\b(?:FROM|JOIN)\s+`?([A-Za-z_][A-Za-z0-9_]*)`?(?:\s+(?:AS\s+)?([A-Za-z_][A-Za-z0-9_]*))?",
    re.I,
)
ON_CLAUSE_RE = re.compile(
    r"\bON\b\s*(.*?)(?=\bJOIN\b|\bWHERE\b|\bGROUP\s+BY\b|\bORDER\s+BY\b|\bLIMIT\b|\bFETCH\b|$)",
    re.I | re.S,
)
CLAUSE_RE = {
    "where": re.compile(
        r"\bWHERE\b\s*(.*?)(?=\bGROUP\s+BY\b|\bORDER\s+BY\b|\bLIMIT\b|\bFETCH\b|$)",
        re.I | re.S,
    ),
    "group_by": re.compile(
        r"\bGROUP\s+BY\b\s*(.*?)(?=\bORDER\s+BY\b|\bLIMIT\b|\bFETCH\b|$)",
        re.I | re.S,
    ),
    "order_by": re.compile(r"\bORDER\s+BY\b\s*(.*?)(?=\bLIMIT\b|\bFETCH\b|$)", re.I | re.S),
}
PREDICATE_COL_RE = re.compile(
    r"`?([A-Za-z_][A-Za-z0-9_]*)`?\." r"`?([A-Za-z_][A-Za-z0-9_]*)`?\s*" r"(=|<>|!=|<=|>=|<|>|LIKE|IN|BETWEEN)",
    re.I,
)
PREDICATE_UNQUAL_COL_RE = re.compile(
    r"\b`?([A-Za-z_][A-Za-z0-9_]*)`?\b\s*(=|<>|!=|<=|>=|<|>|LIKE|IN|BETWEEN)",
    re.I,
)
GROUP_ORDER_COL_RE = re.compile(r"`?([A-Za-z_][A-Za-z0-9_]*)`?\.`?([A-Za-z_][A-Za-z0-9_]*)`?", re.I)
GROUP_ORDER_UNQUAL_COL_RE = re.compile(r"\b`?([A-Za-z_][A-Za-z0-9_]*)`?\b", re.I)
INSERT_RE = re.compile(r"^\s*INSERT\s+INTO\s+`?([A-Za-z_][A-Za-z0-9_]*)`?", re.I)
UPDATE_RE = re.compile(r"^\s*UPDATE\s+`?([A-Za-z_][A-Za-z0-9_]*)`?", re.I)
DELETE_RE = re.compile(r"^\s*DELETE\s+FROM\s+`?([A-Za-z_][A-Za-z0-9_]*)`?", re.I)

SQL_NON_COLUMN_WORDS = {
    "AND",
    "OR",
    "NOT",
    "IN",
    "IS",
    "NULL",
    "LIKE",
    "BETWEEN",
    "ASC",
    "DESC",
    "DATE",
    "CURRENT_DATE",
    "INTERVAL",
    "DAY",
    "MONTH",
    "QUARTER",
    "COUNT",
    "SUM",
    "AVG",
    "MIN",
    "MAX",
    "DISTINCT",
    "FETCH",
    "FIRST",
    "ROWS",
    "ONLY",
}


@dataclass
class IndexDef:
    table: str
    name: str
    columns: Tuple[str, ...]
    non_unique: bool


@dataclass
class IndexAction:
    action: str
    table: str
    index_name: str
    columns: Tuple[str, ...]
    reason: str
    sql: str


def load_sql_statements(path: str) -> List[str]:
    with open(path, "r", encoding="utf-8") as f:
        text = f.read()
    text = SQL_COMMENT_BLOCK.sub(" ", text)
    text = SQL_COMMENT_LINE.sub(" ", text)
    chunks = [part.strip() for part in text.split(";")]
    return [chunk for chunk in chunks if chunk]


def build_alias_map(statement: str) -> Dict[str, str]:
    alias_map: Dict[str, str] = {}
    for table, alias in FROM_JOIN_RE.findall(statement):
        alias_map[table] = table
        if alias and alias.upper() not in {"ON", "WHERE", "GROUP", "ORDER", "LIMIT", "FETCH", "JOIN"}:
            alias_map[alias] = table
    return alias_map


def get_clause_text(statement: str, clause_key: str) -> str:
    match = CLAUSE_RE[clause_key].search(statement)
    return match.group(1) if match else ""


def collect_predicate_columns(
    clause_text: str,
    alias_map: Dict[str, str],
    score_delta_eq: int,
    score_delta_range: int,
    table_scores: Dict[str, Counter],
    query_table_scores: Dict[str, Counter],
) -> None:
    base_tables = sorted(set(alias_map.values()))
    single_table = base_tables[0] if len(base_tables) == 1 else None

    for alias, column, operator in PREDICATE_COL_RE.findall(clause_text):
        table = alias_map.get(alias)
        if not table:
            continue
        op = operator.upper()
        delta = score_delta_eq if op in {"=", "IN"} else score_delta_range
        table_scores[table][column] += delta
        query_table_scores[table][column] += delta

    if not single_table:
        return

    for column, operator in PREDICATE_UNQUAL_COL_RE.findall(clause_text):
        if column.upper() in SQL_NON_COLUMN_WORDS:
            continue
        op = operator.upper()
        delta = score_delta_eq if op in {"=", "IN"} else score_delta_range
        table_scores[single_table][column] += delta
        query_table_scores[single_table][column] += delta


def collect_group_order_columns(
    clause_text: str,
    alias_map: Dict[str, str],
    delta: int,
    table_scores: Dict[str, Counter],
    query_table_scores: Dict[str, Counter],
) -> None:
    base_tables = sorted(set(alias_map.values()))
    single_table = base_tables[0] if len(base_tables) == 1 else None

    for alias, column in GROUP_ORDER_COL_RE.findall(clause_text):
        table = alias_map.get(alias)
        if not table:
            continue
        table_scores[table][column] += delta
        query_table_scores[table][column] += delta

    if not single_table:
        return

    for column in GROUP_ORDER_UNQUAL_COL_RE.findall(clause_text):
        if column.upper() in SQL_NON_COLUMN_WORDS:
            continue
        table_scores[single_table][column] += delta
        query_table_scores[single_table][column] += delta


def analyze_usage(statements: Sequence[str]) -> Tuple[Dict[str, Counter], Dict[str, Counter], Dict[str, int]]:
    table_scores: Dict[str, Counter] = defaultdict(Counter)
    pair_scores: Dict[str, Counter] = defaultdict(Counter)
    table_write_counts: Dict[str, int] = defaultdict(int)

    for statement in statements:
        alias_map = build_alias_map(statement)
        query_table_scores: Dict[str, Counter] = defaultdict(Counter)

        for on_text in ON_CLAUSE_RE.findall(statement):
            collect_predicate_columns(on_text, alias_map, 5, 4, table_scores, query_table_scores)

        where_text = get_clause_text(statement, "where")
        if where_text:
            collect_predicate_columns(where_text, alias_map, 4, 3, table_scores, query_table_scores)

        for clause_key in ("group_by", "order_by"):
            clause_text = get_clause_text(statement, clause_key)
            if clause_text:
                collect_group_order_columns(clause_text, alias_map, 1, table_scores, query_table_scores)

        for table, col_scores in query_table_scores.items():
            top_columns = [col for col, _ in col_scores.most_common(3)]
            if len(top_columns) < 2:
                continue
            for col_a, col_b in itertools.combinations(top_columns, 2):
                pair_scores[table][(col_a, col_b)] += 1

        for pattern in (INSERT_RE, UPDATE_RE, DELETE_RE):
            match = pattern.match(statement)
            if match:
                table_write_counts[match.group(1)] += 1
                break

    return table_scores, pair_scores, table_write_counts


def load_existing_indexes(cursor, schema: str) -> Dict[str, Dict[str, IndexDef]]:
    cursor.execute(
        """
        SELECT TABLE_NAME, INDEX_NAME, NON_UNIQUE, SEQ_IN_INDEX, COLUMN_NAME
        FROM INFORMATION_SCHEMA.STATISTICS
        WHERE TABLE_SCHEMA = %s
        ORDER BY TABLE_NAME, INDEX_NAME, SEQ_IN_INDEX
        """,
        (schema,),
    )
    rows = cursor.fetchall()

    grouped: Dict[Tuple[str, str], Dict[str, object]] = {}
    for table, index_name, non_unique, _, column_name in rows:
        key = (table, index_name)
        if key not in grouped:
            grouped[key] = {"table": table, "index_name": index_name, "non_unique": bool(non_unique), "columns": []}
        grouped[key]["columns"].append(column_name)

    result: Dict[str, Dict[str, IndexDef]] = defaultdict(dict)
    for (_, _), payload in grouped.items():
        index = IndexDef(
            table=payload["table"],
            name=payload["index_name"],
            columns=tuple(payload["columns"]),
            non_unique=payload["non_unique"],
        )
        result[index.table][index.name] = index
    return result


def load_foreign_key_prefixes(cursor, schema: str) -> Dict[str, List[Tuple[str, ...]]]:
    cursor.execute(
        """
        SELECT TABLE_NAME, CONSTRAINT_NAME, COLUMN_NAME, ORDINAL_POSITION
        FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
        WHERE TABLE_SCHEMA = %s
          AND REFERENCED_TABLE_NAME IS NOT NULL
        ORDER BY TABLE_NAME, CONSTRAINT_NAME, ORDINAL_POSITION
        """,
        (schema,),
    )
    rows = cursor.fetchall()

    grouped: Dict[Tuple[str, str], List[str]] = defaultdict(list)
    for table, constraint_name, column_name, _ in rows:
        grouped[(table, constraint_name)].append(column_name)

    result: Dict[str, List[Tuple[str, ...]]] = defaultdict(list)
    for (table, _), columns in grouped.items():
        result[table].append(tuple(columns))
    return result


def is_covered_by_existing(candidate: Tuple[str, ...], indexes: Dict[str, IndexDef]) -> bool:
    for index in indexes.values():
        if len(index.columns) >= len(candidate) and index.columns[: len(candidate)] == candidate:
            return True
    return False


def supports_fk_prefix(index_cols: Tuple[str, ...], fk_prefixes: List[Tuple[str, ...]]) -> bool:
    for fk_cols in fk_prefixes:
        if len(index_cols) >= len(fk_cols) and index_cols[: len(fk_cols)] == fk_cols:
            return True
    return False


def shorten_name(base: str, max_len: int = 64) -> str:
    return base if len(base) <= max_len else base[:max_len]


def decide_actions(
    table_scores: Dict[str, Counter],
    pair_scores: Dict[str, Counter],
    table_write_counts: Dict[str, int],
    existing_indexes: Dict[str, Dict[str, IndexDef]],
    fk_prefixes: Dict[str, List[Tuple[str, ...]]],
    min_score: int,
    min_pair_hits: int,
    write_penalty: float,
) -> List[IndexAction]:
    actions: List[IndexAction] = []

    # Drop indexes that are low-value for current workload.
    for table, idx_map in existing_indexes.items():
        for index in idx_map.values():
            if not index.non_unique:
                continue
            if index.name == "PRIMARY":
                continue
            if supports_fk_prefix(index.columns, fk_prefixes.get(table, [])):
                continue

            first_col_score = table_scores.get(table, Counter()).get(index.columns[0], 0)
            index_value = first_col_score - (write_penalty * table_write_counts.get(table, 0))
            if index_value >= 0:
                continue

            sql = f"ALTER TABLE `{table}` DROP INDEX `{index.name}`"
            reason = (
                f"leftmost column {index.columns[0]} score={first_col_score}, "
                f"writes={table_write_counts.get(table, 0)}, net={index_value:.2f}"
            )
            actions.append(
                IndexAction(
                    action="drop",
                    table=table,
                    index_name=index.name,
                    columns=index.columns,
                    reason=reason,
                    sql=sql,
                )
            )

    # Create missing single-column indexes.
    for table, col_scores in table_scores.items():
        idx_map = existing_indexes.get(table, {})
        writes = table_write_counts.get(table, 0)

        for column, raw_score in col_scores.most_common():
            net_score = raw_score - (write_penalty * writes)
            if raw_score < min_score or net_score < 1:
                continue
            candidate = (column,)
            if is_covered_by_existing(candidate, idx_map):
                continue

            index_name = shorten_name(f"idx_auto_{table}_{column}")
            sql = f"CREATE INDEX `{index_name}` ON `{table}` (`{column}`)"
            reason = f"column score={raw_score}, writes={writes}, net={net_score:.2f}"
            actions.append(
                IndexAction(
                    action="create",
                    table=table,
                    index_name=index_name,
                    columns=candidate,
                    reason=reason,
                    sql=sql,
                )
            )
            idx_map[index_name] = IndexDef(table=table, name=index_name, columns=candidate, non_unique=True)

        for pair, pair_hits in pair_scores.get(table, Counter()).most_common():
            if pair_hits < min_pair_hits:
                continue
            col_a_score = col_scores.get(pair[0], 0)
            col_b_score = col_scores.get(pair[1], 0)
            raw_score = (pair_hits * 3) + (col_a_score + col_b_score)
            net_score = raw_score - (write_penalty * writes)
            if net_score < (min_score + 2):
                continue
            if is_covered_by_existing(pair, idx_map):
                continue

            index_name = shorten_name(f"idx_auto_{table}_{pair[0]}_{pair[1]}")
            sql = f"CREATE INDEX `{index_name}` ON `{table}` (`{pair[0]}`, `{pair[1]}`)"
            reason = (
                f"pair_hits={pair_hits}, col_scores=({col_a_score},{col_b_score}), "
                f"writes={writes}, net={net_score:.2f}"
            )
            actions.append(
                IndexAction(
                    action="create",
                    table=table,
                    index_name=index_name,
                    columns=pair,
                    reason=reason,
                    sql=sql,
                )
            )
            idx_map[index_name] = IndexDef(table=table, name=index_name, columns=pair, non_unique=True)

    return actions


def print_actions(actions: Sequence[IndexAction]) -> None:
    if not actions:
        print("No index actions needed for current usage workload.")
        return

    for idx, action in enumerate(actions, start=1):
        print(f"[{idx}] {action.action.upper()} {action.table}.{action.index_name} ({', '.join(action.columns)})")
        print(f"    reason: {action.reason}")
        print(f"    sql: {action.sql};")


def execute_actions(conn, actions: Sequence[IndexAction]) -> None:
    if not actions:
        return

    cursor = conn.cursor()
    try:
        for action in actions:
            cursor.execute(action.sql)
        conn.commit()
    except Exception:
        conn.rollback()
        raise
    finally:
        cursor.close()


def main() -> None:
    # Load .env before parsing args so env-backed defaults are populated.
    load_dotenv()

    parser = argparse.ArgumentParser(description="Workload-aware MySQL index lifecycle manager")
    parser.add_argument("--usage-file", default="usage.sql", help="Path to recent workload SQL file")
    parser.add_argument("--host", default=os.getenv("MYSQL_HOST", "127.0.0.1"))
    parser.add_argument("--port", type=int, default=int(os.getenv("MYSQL_PORT", "3306")))
    parser.add_argument("--user", default=os.getenv("MYSQL_USER", "root"))
    parser.add_argument("--password", default=os.getenv("MYSQL_ROOT_PASSWORD") or os.getenv("MYSQL_PASSWORD"))
    parser.add_argument("--database", default=os.getenv("MYSQL_DATABASE", "tpch"))
    parser.add_argument("--min-score", type=int, default=6, help="Min column score before creating index")
    parser.add_argument("--min-pair-hits", type=int, default=3, help="Min co-occurrences before composite index")
    parser.add_argument("--write-penalty", type=float, default=0.5, help="Penalty multiplier for write-heavy tables")
    parser.add_argument("--apply", action="store_true", help="Execute DDL in MySQL. Default is dry-run")
    args = parser.parse_args()

    if args.password is None:
        raise ValueError(
            "MySQL password is not set. Provide --password or set MYSQL_ROOT_PASSWORD/MYSQL_PASSWORD in .env"
        )

    if not os.path.exists(args.usage_file):
        raise FileNotFoundError(
            f"usage workload file not found: {args.usage_file}. "
            "Create usage.sql with recent query sample first."
        )

    statements = load_sql_statements(args.usage_file)
    if not statements:
        print("No SQL statements found in usage file. Nothing to do.")
        return

    table_scores, pair_scores, table_write_counts = analyze_usage(statements)

    conn = mysql.connector.connect(
        host=args.host,
        port=args.port,
        user=args.user,
        password=args.password,
        database=args.database,
    )

    try:
        cursor = conn.cursor()
        existing_indexes = load_existing_indexes(cursor, args.database)
        fk_prefixes = load_foreign_key_prefixes(cursor, args.database)
        cursor.close()

        actions = decide_actions(
            table_scores=table_scores,
            pair_scores=pair_scores,
            table_write_counts=table_write_counts,
            existing_indexes=existing_indexes,
            fk_prefixes=fk_prefixes,
            min_score=args.min_score,
            min_pair_hits=args.min_pair_hits,
            write_penalty=args.write_penalty,
        )

        print_actions(actions)
        if args.apply:
            execute_actions(conn, actions)
            print(f"Applied {len(actions)} index actions.")
        else:
            print("Dry-run mode. Use --apply to execute these actions.")
    finally:
        conn.close()


if __name__ == "__main__":
    main()
