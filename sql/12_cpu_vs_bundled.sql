select
	m.block_id,
	m.config_id,
	m.cpu_avg_pct as monitor_cpu,
	b.cpu_avg_pct as bundled_cpu,
	m.cpu_avg_pct - b.cpu_avg_pct as diff
from p1_runs m
	join p1_runs b
	on m.block_id = b.block_id
where m.config_id <> 'bundled'
	and b.config_id = 'bundled'
order by m.block_id, m.poll_interval_s;
