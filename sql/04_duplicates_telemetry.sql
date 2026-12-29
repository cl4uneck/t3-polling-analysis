select
	pt.run_id,
	pt.elapsed_s,
	count(*) as num_of_rows
from p1_timeseries pt
group by
	pt.run_id, pt.elapsed_s
having count(*) > 1;
