import os
import csv
import time
import argparse
from pathlib import Path

import mysql.connector
from dotenv import load_dotenv

load_dotenv()

QUERIES_DIR = "Queries"
RESULTS_DIR = "results"
USAGE_DIR = "usage_logs"

DEFAULT_QUERY_FILES = [
    "analytical_queries.sql",
    "read_only_queries.sql",
    "transactional_queries.sql",
    "write_only_queries.sql",
]


def get_connection():
    return mysql.connector.connect(
        host=os.getenv("MYSQL_HOST", "127.0.0.1"),
        port=int(os.getenv("MYSQL_PORT", 3306)),
        user=os.getenv("MYSQL_USER"),
        password=os.getenv("MYSQL_ROOT_PASSWORD"),
        database=os.getenv("MYSQL_DATABASE"),
        autocommit=False,
    )


def ensure_dirs():
    os.makedirs(RESULTS_DIR, exist_ok=True)
    os.makedirs(USAGE_DIR, exist_ok=True)


def get_result_files(label):
    detailed = os.path.join(RESULTS_DIR, f"{label}_query_results.csv")
    summary = os.path.join(RESULTS_DIR, f"{label}_summary.csv")
    usage = os.path.join(USAGE_DIR, f"{label}_usage.sql")
    return detailed, summary, usage


def init_csv(file, headers):
    if not os.path.exists(file):
        with open(file, "w", newline="", encoding="utf-8") as f:
            writer = csv.writer(f)
            writer.writerow(headers)


def read_sql_file(filepath):
    with open(filepath, "r", encoding="utf-8") as f:
        return f.read()


def load_workload_statements():
    statements = []
    for file in DEFAULT_QUERY_FILES:
        path = os.path.join(QUERIES_DIR, file)
        if not os.path.exists(path):
            continue

        sql_text = read_sql_file(path)
        for i, stmt in enumerate(split_sql_statements(sql_text), 1):
            statements.append((file, i, stmt))

    return statements


def split_sql_statements(sql_text):
    statements = []
    current = []
    in_single = False
    in_double = False

    for char in sql_text:
        if char == "'" and not in_double:
            in_single = not in_single
        elif char == '"' and not in_single:
            in_double = not in_double

        if char == ";" and not in_single and not in_double:
            stmt = "".join(current).strip()
            if stmt:
                statements.append(stmt)
            current = []
        else:
            current.append(char)

    trailing = "".join(current).strip()
    if trailing:
        statements.append(trailing)

    return statements


def classify_statement(statement):
    first = statement.strip().split()[0].upper()
    if first == "SELECT":
        return "read"
    if first in {"INSERT", "UPDATE", "DELETE"}:
        return "write"
    return "other"


def preview_statement(statement):
    return " ".join(statement.split())[:120]


def execute_statement(cursor, statement):
    start = time.perf_counter()
    cursor.execute(statement)
    latency = time.perf_counter() - start

    stmt_type = classify_statement(statement)

    if stmt_type == "read":
        rows = cursor.fetchall()
        count = len(rows)
    else:
        count = cursor.rowcount if cursor.rowcount != -1 else 0

    return latency, count, stmt_type


def run_all_workloads(label, start_index=0, max_statements=-1):
    ensure_dirs()

    detailed, summary, usage = get_result_files(label)

    init_csv(detailed, [
        "workload_file", "statement_number", "type",
        "latency", "rows", "status", "error", "preview"
    ])

    init_csv(summary, [
        "workload", "total", "success", "fail",
        "total_time", "avg_time"
    ])

    # reset usage file
    open(usage, "w").close()

    all_statements = load_workload_statements()
    total_available = len(all_statements)

    if start_index < 0:
        start_index = 0

    if max_statements > -1:
        end_index = min(total_available, start_index + max_statements)
    else:
        end_index = total_available

    window = all_statements[start_index:end_index]

    if not window:
        print(f"\nNo statements to run for ({label}).")
        print(f"Usage file → {usage}")
        return

    print(
        f"\nRunning {len(window)} of {total_available} statements "
        f"(start={start_index}, end={end_index}) ({label})"
    )

    conn = get_connection()
    cursor = conn.cursor()

    success = 0
    fail = 0
    workload_stats = {}

    with open(detailed, "a", newline="", encoding="utf-8") as df, \
         open(usage, "a", encoding="utf-8") as uf:

        writer = csv.writer(df)

        for workload_name, stmt_number, stmt in window:
            preview = preview_statement(stmt)

            try:
                latency, count, stmt_type = execute_statement(cursor, stmt)

                writer.writerow([
                    workload_name, stmt_number, stmt_type,
                    f"{latency:.6f}", count,
                    "success", "", preview
                ])

                uf.write(stmt.strip() + ";\n\n")

                stats = workload_stats.setdefault(workload_name, {
                    "total": 0,
                    "success": 0,
                    "fail": 0,
                    "total_time": 0.0,
                })
                stats["total"] += 1
                stats["success"] += 1
                stats["total_time"] += latency

                success += 1
                print(f"  OK {workload_name} #{stmt_number} | {latency:.4f}s")

            except Exception as e:
                conn.rollback()

                writer.writerow([
                    workload_name, stmt_number, "error",
                    "", 0, "failed", str(e), preview
                ])

                stats = workload_stats.setdefault(workload_name, {
                    "total": 0,
                    "success": 0,
                    "fail": 0,
                    "total_time": 0.0,
                })
                stats["total"] += 1
                stats["fail"] += 1

                fail += 1
                print(f"  FAIL {workload_name} #{stmt_number}")

    conn.commit()
    cursor.close()
    conn.close()

    with open(summary, "a", newline="", encoding="utf-8") as sf:
        writer = csv.writer(sf)
        for workload_name, stats in workload_stats.items():
            avg_time = stats["total_time"] / stats["total"] if stats["total"] else 0
            writer.writerow([
                workload_name,
                stats["total"],
                stats["success"],
                stats["fail"],
                f"{stats['total_time']:.6f}",
                f"{avg_time:.6f}",
            ])

    print(f"\nDone ({label})")
    print(f"Usage file → {usage}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--label", default="baseline")
    parser.add_argument("--start-index", type=int, default=0)
    parser.add_argument("--max-statements", type=int, default=-1)
    parser.add_argument("--count-only", action="store_true")
    args = parser.parse_args()

    if args.count_only:
        print(len(load_workload_statements()))
    else:
        run_all_workloads(
            args.label,
            start_index=args.start_index,
            max_statements=args.max_statements,
        )