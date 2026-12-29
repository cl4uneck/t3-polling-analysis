with ranked as (
	select
		run_id,
		latency_ms,
		row_number() over (
			partition by run_id
			order by latency_ms, sample_idx
		) as position,
		count(*) over (partition by run_id) as num_of_samples
	from p1_input_samples
)
select
	r.run_id,
	r.num_of_samples,
	r.latency_ms as calculated_p95_ms,
	pr.input_latency_p95_ms
from ranked r
	join p1_runs pr
	on r.run_id = pr.run_id
where r.position = (95 * r.num_of_samples + 99) / 100
order by r.run_id;
