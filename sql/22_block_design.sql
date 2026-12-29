select
	pr.block_id,
	count(*) as num_of_runs,
	count(distinct pr.config_id) as num_of_configs,
	sum(pr.config_id = 'bundled') as num_of_controls,
	avg(pr.cpu_avg_pct) as avg_cpu
from p1_runs pr
group by pr.block_id
order by pr.block_id;
