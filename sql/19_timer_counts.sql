select
	pr.config_id,
	min(pr.monitor_ticks_observed) as min_tick,
	max(pr.monitor_ticks_observed) as max_tick,
	avg(pr.monitor_ticks_observed) as avg_tick
from p1_runs pr
group by
	config_id;
