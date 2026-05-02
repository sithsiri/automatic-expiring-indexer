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


def run_workload_file(filepath, label, detailed_file, usage_file):
    workload_name = Path(filepath).name
    print(f"\nRunning: {workload_name} ({label})")

    sql_text = read_sql_file(filepath)
    statements = split_sql_statements(sql_text)

    conn = get_connection()
    cursor = conn.cursor()

    success, fail = 0, 0
    start_time = time.perf_counter()

    with open(detailed_file, "a", newline="", encoding="utf-8") as df, \
         open(usage_file, "a", encoding="utf-8") as uf:

        writer = csv.writer(df)

        for i, stmt in enumerate(statements, 1):
            preview = preview_statement(stmt)

            try:
                latency, count, stmt_type = execute_statement(cursor, stmt)

                writer.writerow([
                    workload_name, i, stmt_type,
                    f"{latency:.6f}", count,
                    "success", "", preview
                ])

                # 🔥 THIS BUILDS usage.sql
                uf.write(stmt.strip() + ";\n\n")

                success += 1
                print(f"  OK {i} | {latency:.4f}s")

            except Exception as e:
                conn.rollback()

                writer.writerow([
                    workload_name, i, "error",
                    "", 0, "failed", str(e), preview
                ])

                fail += 1
                print(f"  FAIL {i}")

    conn.commit()
    cursor.close()
    conn.close()

    total_time = time.perf_counter() - start_time
    return len(statements), success, fail, total_time


def run_all_workloads(label):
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

    for file in DEFAULT_QUERY_FILES:
        path = os.path.join(QUERIES_DIR, file)
        if not os.path.exists(path):
            continue

        total, success, fail, total_time = run_workload_file(
            path, label, detailed, usage
        )

        with open(summary, "a", newline="", encoding="utf-8") as sf:
            writer = csv.writer(sf)
            writer.writerow([
                file, total, success, fail,
                f"{total_time:.6f}",
                f"{total_time/total:.6f}"
            ])

    print(f"\nDone ({label})")
    print(f"Usage file → {usage}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--label", default="baseline")
    args = parser.parse_args()

    run_all_workloads(args.label)