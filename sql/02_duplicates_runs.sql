select
	pr.run_id,
	count(*) as num_of_rows
from p1_runs pr
group by
	pr.run_id
having count(*) > 1;
