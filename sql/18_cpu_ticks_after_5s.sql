select
	pt.run_id,
	pt.tick_fired,
	avg(pt.cpu_pct) as avg_cpu,
	max(pt.cpu_pct) as max_cpu,
	count(*) as num_of_intervals
from p1_timeseries pt
	join p1_runs pr
	on pt.run_id = pr.run_id
where pr.config_id = 'monitor_15s'
	and pt.elapsed_s > 5
group by pt.run_id, pt.tick_fired
order by pt.run_id, pt.tick_fired;
