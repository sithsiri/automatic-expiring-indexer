import subprocess
import sys

def run(cmd):
    print(f"\n>>> {cmd}")
    subprocess.run(cmd, shell=True, check=True)

def main():

    # 1. BASELINE RUN
    print("\n================ BASELINE ================\n")
    run("python run_queries.py --label baseline")

    # 2. INDEX OPTIMIZER
    print("\n================ INDEX OPTIMIZATION ================\n")
    run(
        "python workload_aware_index_manager.py "
        "--usage-file usage_logs/baseline_usage.sql "
        "--apply"
    )
    
    # 3. OPTIMIZED RUN (same workload, different label)
    print("\n================ OPTIMIZED WORKLOAD ================\n")
    run("python run_queries.py --label optimized")

    print("\nDONE: baseline → workload → optimization complete")

if __name__ == "__main__":
    main()