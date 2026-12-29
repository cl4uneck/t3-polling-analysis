with ranked as (
	select
		pis.run_id,
		pis.latency_ms,
		row_number() over (partition by pis.run_id order by pis.latency_ms, pis.sample_idx) as position,
		count(*) over (partition by pis.run_id) as num_of_samples,
		max(pis.latency_ms) over (partition by pis.run_id) as max_latency
	from p1_input_samples pis
)
select
	r.run_id,
	r.latency_ms as calculated_p50_ms,
	pr.input_latency_p50_ms,
	r.max_latency,
	pr.input_latency_max_ms
from ranked r
	join p1_runs pr on r.run_id = pr.run_id
where r.position = (r.num_of_samples + 1) / 2
order by r.run_id;
