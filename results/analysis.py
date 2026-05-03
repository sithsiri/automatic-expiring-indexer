from __future__ import annotations

import re
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import pandas as pd


ROOT_DIR = Path(__file__).resolve().parent.parent
RESULTS_DIR = ROOT_DIR / "results"
GRAPHS_DIR = RESULTS_DIR / "graphs"

STRATEGIES = ["baseline", "nodrop", "drop"]
QUERY_RESULT_COLUMNS = [
	"workload_file",
	"statement_number",
	"type",
	"latency",
	"rows",
	"status",
	"error",
	"preview",
]


def natural_window_key(path: Path) -> int:
	match = re.search(r"_w(\d+)_query_results\.csv$", path.name)
	return int(match.group(1)) if match else 0


def find_query_result_files(strategy: str) -> list[Path]:
	if strategy == "baseline":
		file_path = RESULTS_DIR / "baseline_query_results.csv"
		return [file_path] if file_path.exists() else []

	return sorted(
		RESULTS_DIR.glob(f"{strategy}_w*_query_results.csv"),
		key=natural_window_key,
	)


def read_query_results_csv(file_path: Path) -> pd.DataFrame:
	frame = pd.read_csv(file_path)

	if {"statement_number", "status"}.issubset(frame.columns):
		return frame

	headerless = pd.read_csv(file_path, header=None)
	if headerless.shape[1] != len(QUERY_RESULT_COLUMNS):
		raise ValueError(
			f"{file_path.name} has {headerless.shape[1]} columns; expected {len(QUERY_RESULT_COLUMNS)}"
		)

	headerless.columns = QUERY_RESULT_COLUMNS
	return headerless


def normalize_results_frame(frame: pd.DataFrame, source_name: str) -> pd.DataFrame:
	column_map = {
		"latency_seconds": "latency",
		"rows_returned_or_affected": "rows",
		"error_message": "error",
		"statement_preview": "preview",
	}

	renamed = frame.rename(columns=column_map).copy()

	required_columns = {"statement_number", "status"}
	missing = required_columns - set(renamed.columns)
	if missing:
		raise ValueError(f"{source_name} is missing required columns: {sorted(missing)}")

	renamed["latency"] = pd.to_numeric(renamed.get("latency"), errors="coerce")
	renamed["statement_number"] = pd.to_numeric(renamed["statement_number"], errors="coerce")
	renamed["status"] = renamed["status"].astype(str).str.lower()
	renamed["source_file"] = source_name
	renamed["source_order"] = range(len(renamed))

	return renamed


def load_strategy_results(strategy: str) -> pd.DataFrame:
	frames: list[pd.DataFrame] = []

	for source_rank, file_path in enumerate(find_query_result_files(strategy)):
		if not file_path.exists() or file_path.stat().st_size == 0:
			continue

		frame = read_query_results_csv(file_path)
		if frame.empty:
			continue

		normalized = normalize_results_frame(frame, file_path.name)
		normalized["source_rank"] = source_rank
		frames.append(normalized)

	if not frames:
		return pd.DataFrame(columns=["strategy", "completed_query", "cumulative_time_seconds", "latency"])

	combined = pd.concat(frames, ignore_index=True)
	successful = combined[combined["status"] == "success"].copy()
	successful = successful[successful["latency"].notna()].copy()

	successful = successful.sort_values(["source_rank", "source_order"], kind="stable")
	successful["strategy"] = strategy
	successful["completed_query"] = range(1, len(successful) + 1)
	successful["cumulative_time_seconds"] = successful["latency"].cumsum()

	return successful[["strategy", "completed_query", "cumulative_time_seconds", "latency"]]


def build_total_runtime_frame(strategy_frames: dict[str, pd.DataFrame]) -> pd.DataFrame:
	rows = []
	for strategy, frame in strategy_frames.items():
		total_runtime = float(frame["latency"].sum()) if not frame.empty else 0.0
		rows.append({"strategy": strategy, "total_runtime_seconds": total_runtime})

	return pd.DataFrame(rows)


def save_total_runtime_chart(runtime_frame: pd.DataFrame) -> Path:
	fig, ax = plt.subplots(figsize=(8, 5))
	colors = ["#1f77b4", "#2ca02c", "#d62728"]

	bars = ax.bar(runtime_frame["strategy"], runtime_frame["total_runtime_seconds"], color=colors)
	ax.set_title("Baseline vs No-Drop vs Drop Total Runtime")
	ax.set_xlabel("Strategy")
	ax.set_ylabel("Total runtime (seconds)")
	ax.grid(axis="y", linestyle="--", alpha=0.3)

	for bar in bars:
		height = bar.get_height()
		ax.annotate(
			f"{height:.2f}",
			xy=(bar.get_x() + bar.get_width() / 2, height),
			xytext=(0, 4),
			textcoords="offset points",
			ha="center",
			va="bottom",
			fontsize=10,
		)

	fig.tight_layout()

	output_path = GRAPHS_DIR / "total_runtime_comparison.png"
	fig.savefig(output_path, dpi=200, bbox_inches="tight")
	plt.close(fig)
	return output_path


def save_completion_timeline_chart(strategy_frames: dict[str, pd.DataFrame]) -> Path:
	fig, ax = plt.subplots(figsize=(10, 6))
	palette = {
		"baseline": "#1f77b4",
		"nodrop": "#2ca02c",
		"drop": "#d62728",
	}

	for strategy in STRATEGIES:
		frame = strategy_frames.get(strategy, pd.DataFrame())
		if frame.empty:
			continue

		ax.plot(
			frame["cumulative_time_seconds"],
			frame["completed_query"],
			label=strategy,
			linewidth=2,
			color=palette[strategy],
		)

	ax.set_title("Workload Completion Over Time")
	ax.set_xlabel("Cumulative time (seconds)")
	ax.set_ylabel("Completed query number")
	ax.grid(True, linestyle="--", alpha=0.3)
	ax.legend(title="Strategy")

	fig.tight_layout()

	output_path = GRAPHS_DIR / "workload_completion_timeline.png"
	fig.savefig(output_path, dpi=200, bbox_inches="tight")
	plt.close(fig)
	return output_path


def main() -> None:
	GRAPHS_DIR.mkdir(parents=True, exist_ok=True)

	strategy_frames = {strategy: load_strategy_results(strategy) for strategy in STRATEGIES}

	runtime_frame = build_total_runtime_frame(strategy_frames)
	runtime_output = save_total_runtime_chart(runtime_frame)
	timeline_output = save_completion_timeline_chart(strategy_frames)

	print(f"Saved total runtime chart to {runtime_output}")
	print(f"Saved workload completion chart to {timeline_output}")


if __name__ == "__main__":
	main()
