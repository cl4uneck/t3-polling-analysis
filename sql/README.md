# SQL guide

Each file is a single read-only SQLite statement. In DBeaver, import the three CSVs from [data](../data/) using the file stems as table names. Use the first row as headers, commas as delimiters and a decimal point. Import run IDs, configuration names, modes, notes and timestamps as text, counts as integers and measurements as real numbers. `valid_run` can be `true`/`false` or 1/0. Open a query in the same connection and press **Ctrl + Enter**.

Alternatively run `python check.py` from the repository root. It creates a temporary in-memory database. Nothing is written to the original files.

| Query | What I use it for |
|---|---|
| [01_run_flags.sql](01_run_flags.sql) | Count invalid runs, JavaScript errors or nonempty notes for review. |
| [02_duplicates_runs.sql](02_duplicates_runs.sql) | Find duplicate run IDs. Expect no rows. |
| [03_duplicates_samples.sql](03_duplicates_samples.sql) | Find duplicate run ID and keystroke index pairs. Expect no rows. |
| [04_duplicates_telemetry.sql](04_duplicates_telemetry.sql) | Find duplicate run ID and telemetry time pairs. Expect no rows. |
| [05_sample_counts.sql](05_sample_counts.sql) | Compare row counts with non-null input measurements (1,240 each). |
| [06_telemetry_counts.sql](06_telemetry_counts.sql) | Check telemetry completeness (1,260 per field). |
| [07_latency_sorted.sql](07_latency_sorted.sql) | Sort R02 input samples to inspect the percentile rank manually. |
| [08_check_p95.sql](08_check_p95.sql) | Recalculate P95 using nearest rank: position 59 for 62 events. |
| [09_check_cpu.sql](09_check_cpu.sql) | Check mean CPU rounded to four decimal places and peak CPU against 63 samples per run. |
| [10_cpu_latency.sql](10_cpu_latency.sql) | Compare mean CPU, range and mean of run-level P95 values. |
| [11_cpu_by_block.sql](11_cpu_by_block.sql) | Rank configurations by CPU within each block. |
| [12_cpu_vs_bundled.sql](12_cpu_vs_bundled.sql) | Compare CPU with the same block's control in percentage points. |
| [13_latency_vs_bundled.sql](13_latency_vs_bundled.sql) | Compare P95 with the same block's control in milliseconds. |
| [14_rss.sql](14_rss.sql) | Compare starting RSS, ending RSS and the range of RSS changes in MB. |
| [15_js_heap.sql](15_js_heap.sql) | Compare mean heap usage, mean peak and largest peak in MB. |
| [16_memory_timeline.sql](16_memory_timeline.sql) | Inspect RSS and JS heap over time for 15 seconds and the control. |
| [17_cpu_ticks.sql](17_cpu_ticks.sql) | Compare CPU in intervals with and without ticks for each 15-second run. |
| [18_cpu_ticks_after_5s.sql](18_cpu_ticks_after_5s.sql) | Repeat the comparison keeping only samples ending after five seconds. |
| [19_timer_counts.sql](19_timer_counts.sql) | Check observed tick counts against the configured intervals. |
| [20_long_tasks.sql](20_long_tasks.sql) | Count long tasks and compare total and maximum duration in ms. |
| [21_network.sql](21_network.sql) | Compare HTTP requests and WebSocket messages per run. |
| [22_block_design.sql](22_block_design.sql) | Verify five distinct configurations and one control per block. |
| [23_missing_runs.sql](23_missing_runs.sql) | Find missing or unmatched runs, incomplete samples and incorrect index bounds. |
| [24_check_telemetry.sql](24_check_telemetry.sql) | Cross-check tick counts, heap, ending RSS and RSS change against raw measurements. |
| [25_paired_summary.sql](25_paired_summary.sql) | Summarize paired differences against the control and count their directions. |
| [26_compare_15_30.sql](26_compare_15_30.sql) | Subtract the 30-second result from the 15-second result within each block. |
| [27_without_one_block.sql](27_without_one_block.sql) | Repeat that comparison four times, excluding one block at a time. |
| [28_check_latency.sql](28_check_latency.sql) | Recalculate median input latency using nearest rank and check the maximum. |
