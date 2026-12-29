select
	pt.run_id,
	pr.config_id,
	pt.elapsed_s,
	pt.rss_mb,
	pt.js_heap_used_mb,
	pt.tick_fired
from p1_timeseries pt
	join p1_runs pr
	on pt.run_id = pr.run_id
where pr.config_id in ('monitor_15s', 'bundled')
order by pt.run_id, pt.elapsed_s;
