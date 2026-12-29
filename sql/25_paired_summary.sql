select
	m.config_id,
	avg(m.cpu_avg_pct - b.cpu_avg_pct) as diff_cpu,
	sum(m.cpu_avg_pct < b.cpu_avg_pct) as lower_cpu_blocks,
	avg(m.input_latency_p95_ms - b.input_latency_p95_ms) as diff_p95_ms,
	sum(m.input_latency_p95_ms > b.input_latency_p95_ms) as higher_p95_blocks,
	avg(m.js_heap_used_mb_avg - b.js_heap_used_mb_avg) as diff_js_mb
from p1_runs m
	join p1_runs b on m.block_id = b.block_id
where m.config_id <> 'bundled'
	and b.config_id = 'bundled'
group by m.config_id
order by min(m.poll_interval_s);
