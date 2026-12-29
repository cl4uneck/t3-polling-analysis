# T3 Usage Monitor · How often should the timer run?

**I'd start with 15 seconds.** The 30-second setting had the lowest average CPU use. I still chose 15 seconds because it gave the display twice as many opportunities to update for a difference of 0.25 percentage points of one CPU core. Whether the quota data actually got fresher is the next thing I'd measure.

[Read the analysis](report.md) · [Explore the notebook](visualization.ipynb) · [Browse 28 SQL queries](sql/README.md)

| What I measured | No monitor | 15 seconds | 30 seconds |
|---|---:|---:|---:|
| Timer ticks per 126-second run | 0 | 8 | 4 |
| Mean CPU (% of one logical core) | 5.05 | 4.02 | 3.77 |
| Mean of run-level P95 input latency (ms) | 15.95 | 16.45 | 15.20 |
| Mean JavaScript heap (MB) | 94.44 | 88.64 | 92.86 |

![Each point represents one run. Colors identify the four experimental blocks.](figures/cpu.png)

## What changed my mind

I first thought the main argument for 15 seconds was stability. Its CPU range was half that of 30 seconds. But looking at the four blocks separately, each setting used less CPU twice. I also found that leaving out just one block reversed the latency comparison. That made me put less weight on the averages alone.

I worked with **20 runs, 1,240 keystrokes and 1,260 telemetry samples** from a supplied experiment. Those keystrokes aren't 1,240 independent tests. I compared each setting with the control in its own block and used the raw samples to check the reported metrics. The [report](report.md) also covers the 60- and 120-second options, memory, background behavior and when I'd change the default.

## What's in this repo

| File or folder | What it's for |
|---|---|
| [report.md](report.md) | My recommendation, trade-offs, limitations and next experiment. |
| [data/](data/) | The anonymized P1 run summaries, keyboard events, renderer telemetry and metadata. |
| [DATA_DICTIONARY.md](DATA_DICTIONARY.md) | Table keys, units, metric definitions and checksums. |
| [sql/](sql/README.md) | One SQLite query per file, with a guide to the results. Start with [paired comparisons](sql/25_paired_summary.sql) or [the sensitivity check](sql/27_without_one_block.sql). |
| [check.py](check.py) | Loads the CSVs into an in-memory database, runs the SQL checks and prints the paired results. |
| [visualization.ipynb](visualization.ipynb) | Rebuilds all four charts from the raw files using Python, pandas, Matplotlib and Seaborn. |
| [figures/](figures/) | [CPU](figures/cpu.png), [input latency](figures/latency_p95.png), [heap](figures/memory.png) and [timer activity](figures/cpu_timer_r01.png). |
| [requirements.txt](requirements.txt) | Python package versions used for the analysis. |

## Run it locally

I used Python 3.12, SQLite and DBeaver. From the repository root in a fresh Python environment:

```bash
python -m pip install -r requirements.txt
python check.py
```

Open `visualization.ipynb` in VS Code with the Jupyter extension, select the same environment and choose **Run All**. It reads the CSVs directly and writes the charts to `figures/`. To run the queries individually in DBeaver, follow the [SQL guide](sql/README.md).

## My role

I did this analysis myself with help from OpenAI Codex. I worked through the SQL in DBeaver, interpreted the results and chose the 15-second default. Codex helped me check my reasoning, write and review additional queries, build the charts, and draft and translate the documentation. I analyzed the supplied measurements; I didn't run the original benchmark.
