import subprocess
import sys

WINDOW_SIZE = 40

def run(cmd):
    print(f"\n>>> {cmd}")
    subprocess.run(cmd, shell=True, check=True)


def get_total_statements():
    output = subprocess.check_output(
        "python3 run_queries.py --count-only",
        shell=True,
        text=True,
    )
    return int(output.strip())


def run_windowed(label, max_indices=-1):
    total = get_total_statements()
    offset = 0
    window = 1

    while offset < total:
        window_label = f"{label}_w{window}"
        run(
            "python3 run_queries.py "
            f"--label {window_label} "
            f"--start-index {offset} "
            f"--max-statements {WINDOW_SIZE}"
        )

        cmd = (
            "python3 workload_aware_index_manager.py "
            f"--usage-file usage_logs/{window_label}_usage.sql "
            "--apply"
        )

        if max_indices > -1:
            cmd += f" --max-indices {max_indices}"

        run(cmd)

        offset += WINDOW_SIZE
        window += 1

def main():

    # 1. BASELINE RUN
    print("\n================ BASELINE ================\n")
    run("python3 run_queries.py --label baseline")

    # 2. WINDOWED OPTIMIZATION (NO DROPS)
    print("\n================ WINDOWED (NO DROP) ================\n")
    run_windowed("nodrop")

    # 3. WINDOWED OPTIMIZATION (DROP MODE)
    print("\n================ WINDOWED (MAX=5) ================\n")
    run_windowed("drop", max_indices=5)

    print("\nDONE: baseline → windowed nodrop → windowed drop")

if __name__ == "__main__":
    main()