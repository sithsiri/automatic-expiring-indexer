import argparse
import os
import re
from collections import Counter, defaultdict
from dataclasses import dataclass
from typing import Dict, List, Tuple

import mysql.connector
from dotenv import load_dotenv

# =========================
# LOAD ENV
# =========================
load_dotenv()

# =========================
# SCHEMA
# =========================
SCHEMA = {
    "customer": {"c_custkey","c_name","c_address","c_nationkey","c_phone","c_acctbal","c_mktsegment","c_comment"},
    "lineitem": {"l_orderkey","l_partkey","l_suppkey","l_linenumber","l_quantity","l_extendedprice",
                 "l_discount","l_tax","l_returnflag","l_linestatus","l_shipdate","l_commitdate",
                 "l_receiptdate","l_shipinstruct","l_shipmode","l_comment"},
    "nation": {"n_nationkey","n_name","n_regionkey","n_comment"},
    "orders": {"o_orderkey","o_custkey","o_orderstatus","o_totalprice","o_orderdate",
               "o_orderpriority","o_clerk","o_shippriority","o_comment"},
    "part": {"p_partkey","p_name","p_mfgr","p_brand","p_type","p_size","p_container",
             "p_retailprice","p_comment"},
    "partsupp": {"ps_partkey","ps_suppkey","ps_availqty","ps_supplycost","ps_comment"},
    "region": {"r_regionkey","r_name","r_comment"},
    "supplier": {"s_suppkey","s_name","s_address","s_nationkey","s_phone","s_acctbal","s_comment"}
}

def is_valid_column(table, column):
    return column in SCHEMA.get(table, set())

# =========================
# REGEX
# =========================
SQL_COMMENT_BLOCK = re.compile(r"/\*.*?\*/", re.S)
SQL_COMMENT_LINE = re.compile(r"--.*?$|#.*?$", re.M)

FROM_JOIN_RE = re.compile(
    r"\b(?:FROM|JOIN)\s+`?([A-Za-z_][A-Za-z0-9_]*)`?(?:\s+(?:AS\s+)?([A-Za-z_][A-Za-z0-9_]*))?",
    re.I,
)

CLAUSE_RE = {
    "where": re.compile(r"\bWHERE\b\s*(.*?)(?=\bGROUP\s+BY\b|\bORDER\s+BY\b|\bLIMIT\b|$)", re.I | re.S),
}

PREDICATE_COL_RE = re.compile(
    r"`?([A-Za-z_][A-Za-z0-9_]*)`?\.`?([A-Za-z_][A-Za-z0-9_]*)`?\s*(=|<>|!=|<=|>=|<|>|LIKE|IN|BETWEEN)",
    re.I,
)

# =========================
# DATA STRUCTURES
# =========================
@dataclass
class IndexAction:
    table: str
    index_name: str
    column: str
    sql: str
    score: int


@dataclass
class DropAction:
    table: str
    index_name: str
    sql: str
    score: int

# =========================
# PARSER
# =========================
def load_sql_statements(path: str) -> List[str]:
    with open(path, "r", encoding="utf-8") as f:
        text = f.read()
    text = SQL_COMMENT_BLOCK.sub(" ", text)
    text = SQL_COMMENT_LINE.sub(" ", text)
    return [s.strip() for s in text.split(";") if s.strip()]

def build_alias_map(statement: str) -> Dict[str, str]:
    alias_map = {}
    for table, alias in FROM_JOIN_RE.findall(statement):
        alias_map[table] = table
        if alias:
            alias_map[alias] = table
    return alias_map

def get_clause(statement, key):
    m = CLAUSE_RE[key].search(statement)
    return m.group(1) if m else ""

# =========================
# ANALYSIS
# =========================
def analyze_usage(statements):
    table_scores = defaultdict(Counter)

    for stmt in statements:
        alias_map = build_alias_map(stmt)
        where = get_clause(stmt, "where")

        if where:
            for alias, col, _ in PREDICATE_COL_RE.findall(where):
                table = alias_map.get(alias)
                if table and is_valid_column(table, col):
                    table_scores[table][col] += 4

    return table_scores

# =========================
# EXISTING INDEX FETCH
# =========================
def get_existing_indexes(conn):
    cur = conn.cursor()
    cur.execute("""
        SELECT table_name, index_name, column_name
        FROM information_schema.statistics
        WHERE table_schema = DATABASE()
    """)

    existing = set()
    primary_cols = set()
    auto_indexes = []
    auto_seen = set()

    for table, idx, col in cur.fetchall():
        existing.add((table, idx))
        if idx == "PRIMARY":
            primary_cols.add((table, col))
        if idx.startswith("idx_auto_") and (table, idx) not in auto_seen:
            auto_indexes.append((table, idx, col))
            auto_seen.add((table, idx))

    cur.close()
    return existing, primary_cols, auto_indexes

# =========================
# DECIDE INDEXES
# =========================
def decide_actions(table_scores, existing, primary_cols, auto_indexes, max_indices):
    actions = []
    drops = []
    candidate_creates = []

    for table, cols in table_scores.items():
        for col, score in cols.items():
            idx_name = f"idx_auto_{table}_{col}"

            if score < 5:
                continue

            if (table, col) in primary_cols:
                print(f"⏭️ Skipping PK column: {table}.{col}")
                continue

            if (table, idx_name) in existing:
                print(f"⏭️ Already exists: {idx_name}")
                continue

            candidate_creates.append((table, col, score, idx_name))

    if max_indices > -1:
        ranked = []

        for table, idx_name, col in auto_indexes:
            score = table_scores.get(table, Counter()).get(col, 0)
            ranked.append((score, table, idx_name))

        for table, col, score, idx_name in candidate_creates:
            ranked.append((score, table, idx_name))

        ranked.sort(key=lambda row: (-row[0], row[1], row[2]))
        keep_set = {(table, idx_name) for score, table, idx_name in ranked[:max_indices]}

        for table, col, score, idx_name in candidate_creates:
            if (table, idx_name) in keep_set:
                sql = f"CREATE INDEX `{idx_name}` ON `{table}` (`{col}`)"
                actions.append(IndexAction(table, idx_name, col, sql, score))

        for table, idx_name, col in auto_indexes:
            if (table, idx_name) not in keep_set:
                score = table_scores.get(table, Counter()).get(col, 0)
                sql = f"ALTER TABLE `{table}` DROP INDEX `{idx_name}`"
                drops.append(DropAction(table, idx_name, sql, score))
    else:
        for table, col, score, idx_name in candidate_creates:
            sql = f"CREATE INDEX `{idx_name}` ON `{table}` (`{col}`)"
            actions.append(IndexAction(table, idx_name, col, sql, score))

    return actions, drops

# =========================
# EXECUTION
# =========================
def execute(conn, actions, drops):
    cur = conn.cursor()

    for a in actions:
        try:
            cur.execute(a.sql)
            print(f"✅ Created: {a.index_name}")
        except mysql.connector.Error as e:
            if e.errno == 1061:
                print(f"⚠️ Duplicate skipped: {a.index_name}")
            else:
                print(f"❌ Error: {a.index_name} → {e}")
                raise

    for d in drops:
        try:
            cur.execute(d.sql)
            print(f"🗑️ Dropped: {d.index_name}")
        except mysql.connector.Error as e:
            print(f"❌ Error: {d.index_name} → {e}")
            raise

    conn.commit()
    cur.close()

# =========================
# MAIN
# =========================
def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--usage-file", required=True)
    parser.add_argument("--apply", action="store_true")
    parser.add_argument("--max-indices", type=int, default=-1)
    args = parser.parse_args()

    statements = load_sql_statements(args.usage_file)
    table_scores = analyze_usage(statements)

    conn = mysql.connector.connect(
        host=os.getenv("MYSQL_HOST"),
        user=os.getenv("MYSQL_USER"),
        password=os.getenv("MYSQL_ROOT_PASSWORD"),
        database=os.getenv("MYSQL_DATABASE")
    )

    existing, primary_cols, auto_indexes = get_existing_indexes(conn)
    actions, drops = decide_actions(
        table_scores,
        existing,
        primary_cols,
        auto_indexes,
        args.max_indices,
    )

    print("\n======= INDEX PLAN =======")
    if actions:
        for i, a in enumerate(actions, 1):
            print(f"{i}. {a.sql} (score={a.score})")
    else:
        print("(no index creates)")

    if drops:
        print("\n======= DROP PLAN =======")
        for i, d in enumerate(drops, 1):
            print(f"{i}. {d.sql} (score={d.score})")
    else:
        print("\n(no drops)")

    if not args.apply:
        print("\nDry run only")
        conn.close()
        return

    print("\n======= APPLYING INDEXES =======")
    execute(conn, actions, drops)

    conn.close()
    print("\n🎉 Done!")

if __name__ == "__main__":
    main()