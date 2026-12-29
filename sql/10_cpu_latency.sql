select
	pr.config_id,
	count(*) as num_of_runs,
	avg(pr.cpu_avg_pct) as avg_cpu,
	min(pr.cpu_avg_pct) as min_cpu,
	max(pr.cpu_avg_pct) as max_cpu,
	max(pr.cpu_avg_pct) - min(pr.cpu_avg_pct) as range_cpu,
	avg(pr.input_latency_p95_ms) as avg_p95_latency
from p1_runs pr
group by
	pr.config_id
order by min(pr.poll_interval_s);
