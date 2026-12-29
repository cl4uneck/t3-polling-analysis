select
	m.block_id,
	m.config_id,
	m.input_latency_p95_ms as monitor_p95_ms,
	b.input_latency_p95_ms as bundled_p95_ms,
	m.input_latency_p95_ms - b.input_latency_p95_ms as diff
from p1_runs m
	join p1_runs b
	on m.block_id = b.block_id
where m.config_id <> 'bundled'
	and b.config_id = 'bundled'
order by m.block_id, m.poll_interval_s;
