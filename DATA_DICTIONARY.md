# P1 data dictionary

This analysis uses the anonymized DA-001 P1 experiment supplied with T3 Usage Monitor v0.9.4 for T3 Code 0.1.18. The benchmark was recorded on 28 December 2026 on Windows 10 Home 22H2 (19045.6466), with six logical cores, about 16 GiB of RAM and a 1,100 × 780 CSS-pixel window. The profile was isolated, with one active Codex account, no open project, an empty draft, the sidebar open, dark theme, medium compact bar and update checks disabled. OS background processes were not isolated.

## Design

Four blocks each contained a random permutation of five configurations. Each configuration occupied a different position across blocks, with no immediate repeat at a block boundary. The standard interface is `bundled`. The alternatives are `monitor_15s`, `monitor_30s`, `monitor_60s` and `monitor_120s`.

Warm-up lasted 18 seconds followed by 7 seconds for focus to settle. Over a 126-second window the editor received 31 pairs of a printable Latin key and Backspace, without sending messages. The first key was scheduled at 1 second and subsequent keys at 2-second intervals. Telemetry covers the chat renderer only. CPU is expressed as a percentage of a single logical core. One MB is 1,000,000 bytes. CSVs use a header row, commas and decimal points.

## [p1_runs.csv](data/p1_runs.csv) · 20 rows

One row per run. `run_id` is the shared key. Aggregate each child table by run before combining metrics from both; a direct join on run ID would multiply observations.

| Field | Meaning |
|---|---|
| `run_id`, `block_id`, `run_order` | Run identifier, experimental block and one-based global sequence number. |
| `started_at_utc` | ISO 8601 start timestamp in UTC. |
| `config_id`, `mode` | Configuration and interface mode (`bundled` or `compact_bar`). |
| `poll_interval_s` | Fallback period in seconds. Zero denotes the control, not continuous polling. |
| `duration_s`, `active_accounts`, `keystrokes_sent` | Planned window in seconds, active account count and number of keys sent. |
| `input_latency_p50_ms`, `input_latency_p95_ms`, `input_latency_max_ms` | Nearest-rank median, P95 and maximum input delay in milliseconds. Rank = ceiling of quantile × count, starting at one. |
| `long_tasks_count`, `long_tasks_total_ms`, `long_tasks_max_ms` | PerformanceObserver long tasks starting within the window, total and longest duration in ms. Maximum is zero if none occurred. |
| `cpu_avg_pct`, `cpu_peak_pct` | Arithmetic mean and maximum interval CPU. |
| `rss_mb_start`, `rss_mb_end`, `rss_mb_delta` | Resident working set at start, end and end minus start in MB. |
| `js_heap_used_mb_avg`, `js_heap_used_mb_peak` | Average and peak JS heap used at interval ends in MB. |
| `monitor_ticks_observed` | Monitor `useClock` callbacks, not network requests. |
| `active_timers_end`, `active_intervals_end`, `event_listeners_end` | Pending timeouts, active intervals and DOM listeners across the renderer at window end. |
| `http_requests_count`, `ws_messages_count` | HTTP(S) request events and WebSocket data frames in both directions. |
| `js_errors_count` | Uncaught errors and unhandled promise rejections. |
| `valid_run`, `notes` | Protocol flag defined in the metadata and optional notes. |

## [p1_input_samples.csv](data/p1_input_samples.csv) · 1,240 rows

One event per `run_id` and one-based `sample_idx`. `elapsed_ms` is the time since the start of the run. `latency_ms` measures the time from trusted keydown to the first animation-frame callback after the corresponding input, not the time to display a frame.

## [p1_timeseries.csv](data/p1_timeseries.csv) · 1,260 rows

One approximately two-second interval per `run_id` and `elapsed_s`. The timestamp marks the end of the interval. `cpu_pct` is the increase in user and kernel CPU time divided by elapsed wall time, multiplied by 100. `rss_mb` is the working set from GetProcessMemoryInfo. `js_heap_used_mb` is CDP JSHeapUsedSize in MB. `tick_fired` counts monitor callbacks since the previous sample.

## [p1_meta.json](data/p1_meta.json)

The metadata describes the schema, platform, build, window, profile, exclusions and account count. `workload` contains timing, input sequence and randomized block order. `actual_window_ms_by_run` records measured duration. `metrics` describes validity rules and definitions. `sha256` lists the original CSV hashes.

- `hidden_tab_pause`: a 15-second timer with the tab hidden for 35 seconds. Snapshots: `before`, `atStart`, `end`, `restored`. `elapsed_ms` is time hidden, `ticks` counts timer calls during that period.
- `mount_unmount_10x`: ten panel open/close cycles, then navigation to settings and back in the same document. Garbage collection preceded each snapshot: `before`, `after`, `settings`, `remounted`.
- `hidden`, `mounted`, `bar`, `panel` describe visibility and component state. `monitor_intervals` lists monitor periods in ms. `active_timers`, `active_intervals` and `event_listeners` are renderer-wide counts.

## SHA-256 of the files in this repository

```text
680200abb573a2cb30466387fde53253dd4c617e81bfce7f4c508d0e7590ee99  data/p1_input_samples.csv
39751c24591f766c9849cad329b9719cdb6555cd1b7ca46a4eed41a6d9c96af3  data/p1_meta.json
96e7de3172a56075ad31fe295d7c02401b3643a631c4c7ad7448aed65d4226d8  data/p1_runs.csv
38c68bb0bed22fc7b261baf630995388bbf7321f189c82fc7afcc294447c3d7e  data/p1_timeseries.csv
```

The supplied dictionary lists `fa655870b57dbf7dac61615dbb15e7e1ee427e321f91476ef3f1f98c52221358` for the JSON. That hash matches the same contents with CRLF line endings. The copy here retains the original Git checkout with LF.
