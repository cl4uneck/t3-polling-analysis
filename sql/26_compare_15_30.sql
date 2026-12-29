select
	m.block_id,
	m.cpu_avg_pct - b.cpu_avg_pct as diff_cpu,
	m.input_latency_p95_ms - b.input_latency_p95_ms as diff_p95_ms,
	m.js_heap_used_mb_avg - b.js_heap_used_mb_avg as diff_js_mb
from p1_runs m
	join p1_runs b on m.block_id = b.block_id
where m.config_id = 'monitor_15s'
	and b.config_id = 'monitor_30s'
order by m.block_id;
