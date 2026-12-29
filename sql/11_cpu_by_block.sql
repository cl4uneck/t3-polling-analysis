select
	pr.block_id,
	pr.config_id,
	pr.cpu_avg_pct
from p1_runs pr
order by
	block_id asc,
	cpu_avg_pct desc;
