with ids as (
	select run_id from p1_runs
	union
	select run_id from p1_input_samples
	union
	select run_id from p1_timeseries
), samples as (
	select
		pis.run_id,
		count(*) as num_of_samples,
		min(pis.sample_idx) as first_idx,
		max(pis.sample_idx) as last_idx
	from p1_input_samples pis
	group by pis.run_id
), telemetry as (
	select
		pt.run_id,
		count(*) as num_of_intervals
	from p1_timeseries pt
	group by pt.run_id
)
select
	i.run_id,
	s.num_of_samples,
	t.num_of_intervals
from ids i
	left join p1_runs pr on i.run_id = pr.run_id
	left join samples s on i.run_id = s.run_id
	left join telemetry t on i.run_id = t.run_id
where pr.run_id is null
	or s.num_of_samples is not 62
	or s.first_idx is not 1
	or s.last_idx is not 62
	or t.num_of_intervals is not 63;
