select
	pr.config_id,
	sum(pr.long_tasks_count) as num_of_tasks,
	sum(pr.long_tasks_total_ms) as total_ms,
	max(pr.long_tasks_max_ms) as max_ms
from p1_runs pr
group by
	pr.config_id;
