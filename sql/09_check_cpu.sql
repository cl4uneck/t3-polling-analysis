with raw as(
	select
		pt.run_id,
		count(*) as num_of_samples,
		round(avg(pt.cpu_pct), 4) as avg_cpu,
		max(pt.cpu_pct) as max_cpu
	from p1_timeseries pt
	group by pt.run_id
)
select
	r.*,
	pr.cpu_avg_pct,
	pr.cpu_peak_pct
from raw r
	join p1_runs pr
	on r.run_id = pr.run_id
order by r.run_id;
