import os
import csv
import time
from pathlib import Path

import mysql.connector
from dotenv import load_dotenv


load_dotenv()

QUERIES_DIR = "Queries"
RESULTS_DIR = "results"

DETAILED_RESULTS_FILE = os.path.join(RESULTS_DIR, "query_results.csv")
SUMMARY_RESULTS_FILE = os.path.join(RESULTS_DIR, "workload_summary.csv")

DEFAULT_QUERY_FILES = [
    "analytical_queries.sql",
    "read_only_queries.sql",
    "transactional_queries.sql",
    "write_only_queries.sql",
]


def get_connection():
    return mysql.connector.connect(
        host="127.0.0.1",
        port=3306,
        user="root",
        password=os.getenv("MYSQL_ROOT_PASSWORD"),
        database=os.getenv("MYSQL_DATABASE"),
        autocommit=False,
    )


def ensure_results_dir():
    os.makedirs(RESULTS_DIR, exist_ok=True)


def ensure_result_files():
    ensure_results_dir()

    if not os.path.exists(DETAILED_RESULTS_FILE):
        with open(DETAILED_RESULTS_FILE, "w", newline="", encoding="utf-8") as f:
            writer = csv.writer(f)
            writer.writerow([
                "workload_file",
                "statement_number",
                "statement_type",
                "latency_seconds",
                "rows_returned_or_affected",
                "status",
                "error_message",
                "statement_preview",
            ])

    if not os.path.exists(SUMMARY_RESULTS_FILE):
        with open(SUMMARY_RESULTS_FILE, "w", newline="", encoding="utf-8") as f:
            writer = csv.writer(f)
            writer.writerow([
                "workload_file",
                "total_statements",
                "successful_statements",
                "failed_statements",
                "total_time_seconds",
                "average_statement_time_seconds",
            ])


def read_sql_file(filepath):
    with open(filepath, "r", encoding="utf-8") as f:
        return f.read()


def split_sql_statements(sql_text):
    statements = []
    current = []

    in_single_quote = False
    in_double_quote = False

    for char in sql_text:
        if char == "'" and not in_double_quote:
            in_single_quote = not in_single_quote
        elif char == '"' and not in_single_quote:
            in_double_quote = not in_double_quote

        if char == ";" and not in_single_quote and not in_double_quote:
            statement = "".join(current).strip()
            if statement:
                statements.append(statement)
            current = []
        else:
            current.append(char)

    trailing = "".join(current).strip()
    if trailing:
        statements.append(trailing)

    return statements


def classify_statement(statement):
    first_word = statement.strip().split()[0].upper()

    if first_word == "SELECT":
        return "read"
    if first_word in {"INSERT", "UPDATE", "DELETE"}:
        return "write"
    if first_word in {"BEGIN", "COMMIT", "ROLLBACK", "START"}:
        return "transaction_control"
    return "other"


def preview_statement(statement, limit=120):
    return " ".join(statement.split())[:limit]


def execute_statement(cursor, statement):
    start = time.perf_counter()
    cursor.execute(statement)
    latency = time.perf_counter() - start

    stmt_type = classify_statement(statement)

    if stmt_type == "read":
        rows = cursor.fetchall()
        row_count = len(rows)
    else:
        row_count = cursor.rowcount if cursor.rowcount != -1 else 0

    return latency, row_count, stmt_type


def log_detailed_result(writer, workload_file, stmt_num, stmt_type, latency, row_count, status, error_message, preview):
    writer.writerow([
        workload_file,
        stmt_num,
        stmt_type,
        f"{latency:.6f}" if latency is not None else "",
        row_count,
        status,
        error_message,
        preview,
    ])


def log_summary_result(writer, workload_file, total_statements, successful_statements, failed_statements, total_time, avg_time):
    writer.writerow([
        workload_file,
        total_statements,
        successful_statements,
        failed_statements,
        f"{total_time:.6f}",
        f"{avg_time:.6f}",
    ])


def run_workload_file(filepath):
    workload_name = Path(filepath).name
    print(f"\nRunning workload file: {workload_name}")

    sql_text = read_sql_file(filepath)
    statements = split_sql_statements(sql_text)

    if not statements:
        print("  No statements found.")
        return

    print(f"  Found {len(statements)} statements.")

    conn = get_connection()
    cursor = conn.cursor()

    success_count = 0
    fail_count = 0

    workload_start = time.perf_counter()

    try:
        with open(DETAILED_RESULTS_FILE, "a", newline="", encoding="utf-8") as detail_f:
            detail_writer = csv.writer(detail_f)

            for i, statement in enumerate(statements, start=1):
                stmt_type = classify_statement(statement)
                preview = preview_statement(statement)

                print(f"  [{i}/{len(statements)}] {stmt_type}: {preview}")

                try:
                    latency, row_count, stmt_type = execute_statement(cursor, statement)

                    log_detailed_result(
                        detail_writer,
                        workload_name,
                        i,
                        stmt_type,
                        latency,
                        row_count,
                        "success",
                        "",
                        preview,
                    )

                    success_count += 1
                    print(f"      OK | {latency:.6f}s | rows={row_count}")

                except mysql.connector.Error as e:
                    conn.rollback()

                    log_detailed_result(
                        detail_writer,
                        workload_name,
                        i,
                        stmt_type,
                        None,
                        0,
                        "failed",
                        str(e),
                        preview,
                    )

                    fail_count += 1
                    print(f"      FAILED | {e}")

            try:
                conn.commit()
            except mysql.connector.Error:
                pass

    finally:
        cursor.close()
        conn.close()

    workload_total_time = time.perf_counter() - workload_start
    avg_time = workload_total_time / len(statements) if statements else 0.0

    with open(SUMMARY_RESULTS_FILE, "a", newline="", encoding="utf-8") as summary_f:
        summary_writer = csv.writer(summary_f)
        log_summary_result(
            summary_writer,
            workload_name,
            len(statements),
            success_count,
            fail_count,
            workload_total_time,
            avg_time,
        )

    print(f"  Total time: {workload_total_time:.6f}s")
    print(f"  Average per statement: {avg_time:.6f}s")
    print(f"  Success: {success_count}, Failed: {fail_count}")


def run_all_workloads(query_files=None):
    if query_files is None:
        query_files = DEFAULT_QUERY_FILES

    ensure_result_files()

    for filename in query_files:
        full_path = os.path.join(QUERIES_DIR, filename)

        if not os.path.exists(full_path):
            print(f"\nSkipping missing file: {full_path}")
            continue

        run_workload_file(full_path)

    print(f"\nDetailed results saved to: {DETAILED_RESULTS_FILE}")
    print(f"Summary results saved to: {SUMMARY_RESULTS_FILE}")


if __name__ == "__main__":
    run_all_workloads()