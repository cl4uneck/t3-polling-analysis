# What should the default polling interval be in T3 Usage Monitor 1.0.0?

**I'd set it to 15 seconds for the compact bar.** The 30-second setting used less CPU on average and had a lower mean P95 input latency. I’d accept the difference — **0.25 percentage points of one logical core and 1.25 ms of P95 latency** — to give the timer twice as many chances to update the display: eight ticks instead of four in 126 seconds.

That's a choice about how often the display can update. A timer tick doesn't guarantee new data from the server. The experiment didn't measure how old the displayed quota data actually was.

## Why 15 seconds over 30?

I compared four intervals with the standard interface without the monitor (`bundled`). Each configuration ran once in each of four randomized blocks. The values below are averages across those four runs. CPU range is the highest run average minus the lowest.

| Setting | Ticks per run | CPU (% of one core) | CPU range (pp) | Mean run P95 (ms) | Mean JS heap (MB) |
|---|---:|---:|---:|---:|---:|
| No monitor | 0 | 5.05 | 2.81 | 15.95 | 94.44 |
| **15 s** | **8** | **4.02** | **1.16** | **16.45** | **88.64** |
| 30 s | 4 | 3.77 | 2.32 | 15.20 | 92.86 |
| 60 s | 2 | 4.91 | 2.26 | 16.50 | 87.91 |
| 120 s | 1 | 3.81 | 3.02 | 15.80 | 87.51 |

I initially liked 15 seconds because the CPU range was half that of 30 seconds. When I compared them block by block, though, 15 seconds used less CPU in only two of four blocks. Four runs aren't enough to promise that it will always be more consistent.

The 60- and 120-second settings used slightly less JS heap than 15 seconds. Both had higher mean CPU and P95 than 30 seconds and updated less often. **If CPU use takes priority, I'd pick 30 seconds.**

![Mean CPU per run, with one point per block and configuration](figures/cpu.png)

Each point is one run. Mean CPU across configurations went from 3.54% in block 1 to 5.42% in block 4. That's why I used the control from the same block. Both 15 and 30 seconds came in below the control in all four blocks. Background OS activity wasn't isolated, so I wouldn't claim that installing the monitor reduces CPU use.

## What about input latency?

At 15 seconds, P95 was higher than the control in three of four blocks, by 0.50 ms on average across all four. At 30 seconds, it was higher in two blocks but lower by 0.75 ms on average. Latency here runs from keydown to the first `requestAnimationFrame` callback after input. It doesn't measure when a frame actually appears on screen.

![Run-level P95 input latency by configuration and block](figures/latency_p95.png)

Block 3 stood out: **19.6 ms at 15 seconds versus 13.8 ms at 30 seconds**. I repeated the comparison four times, leaving out one block each time. Without block 3, the direction flips: 15 seconds is ahead by 0.27 ms. I kept all runs in the final result because there was no reason to discard that block. These measurements alone can't tell me whether users notice the difference.

## Why the memory numbers didn't rule out 15 seconds

The range of changes in resident memory (RSS) at 15 seconds caught my attention: 72.50 MB. But the runs started at different memory levels. Mean end-of-run RSS was between 396.86 and 399.12 MB across all configurations, with 15 seconds at 396.86 MB. I also looked at the memory used by JavaScript objects.

![Mean JavaScript heap usage and mean of per-run peaks](figures/memory.png)

Mean JS heap usage was 88.64 MB at 15 seconds and 92.86 MB at 30 seconds. The corresponding averages of run peaks were 128.20 and 143.54 MB. A 126-second window can't rule out memory growth over hours of use.

## What happened when the timer fired?

![CPU in R01 with intervals containing timer ticks highlighted](figures/cpu_timer_r01.png)

In R01 the CPU peak occurred between seconds 2 and 4. RSS dropped by about 108 MB in that interval, with no timer tick. The measurements don't establish what caused the spike.

For the 15-second setting, mean CPU was higher in intervals containing ticks in two runs and lower in the other two. Removing samples ending in the first five seconds didn't change that split. No long tasks or uncaught JavaScript errors were recorded. The 15-second setting averaged 1.5 HTTP requests and 25.75 WebSocket messages per run, versus 1.75 and 26 at 30 seconds. I didn't see network activity consistently increase with timer frequency.

In a separate 15-second test, the timer fired zero times while the tab was hidden for 35 seconds. One timer interval was active again on return. After ten panel open/close cycles there was still just one interval. Event listeners increased from 1,157 to 1,161. The counts cover the whole renderer, so I can't attribute that change to the monitor alone.

## How I checked the data

- All four blocks contained all five configurations, including one control. Each of the 20 runs had 62 keystrokes and 63 telemetry samples. The key, completeness and missing-value checks found no issues in the fields tested. All runs were marked valid.
- I recalculated P50, P95 and maximum input latency from the keystrokes. P95 is the 59th of 62 sorted values under the nearest-rank rule. All runs matched the summary. Mean and peak CPU, JS heap, final RSS, RSS change and tick counts also matched within rounding precision.
- All three CSV SHA-256 checksums matched the supplied data dictionary. The metadata JSON uses LF endings in the supplied repository; its checksum matches the dictionary when calculated with CRLF endings in memory. I kept the source files unchanged.

## When I'd reconsider

The test covered one Windows 10 machine, one profile, one account and a medium compact bar. The workload simulated typing without sending messages. CPU and memory refer to the chat renderer, not the entire system. Results may differ with the panel open, multiple accounts, Linux or macOS.

I'd repeat the 15 vs. 30 comparison in longer sessions and log the age of the data actually shown on screen. **If 15 seconds doesn't improve freshness or repeatedly makes input slower, I'd switch to 30 seconds.**

[Project overview and reproduction steps](README.md) · [SQL guide](sql/README.md)
