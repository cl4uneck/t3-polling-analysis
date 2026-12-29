with paired as (
	select
		m.block_id,
		m.cpu_avg_pct - b.cpu_avg_pct as diff_cpu,
		m.input_latency_p95_ms - b.input_latency_p95_ms as diff_p95_ms
	from p1_runs m
		join p1_runs b on m.block_id = b.block_id
	where m.config_id = 'monitor_15s'
		and b.config_id = 'monitor_30s'
)
select
	a.block_id as excluded_block,
	round(avg(b.diff_cpu), 4) as avg_diff_cpu,
	round(avg(b.diff_p95_ms), 3) as avg_diff_p95_ms
from paired a
	join paired b on a.block_id <> b.block_id
group by a.block_id
order by a.block_id;
