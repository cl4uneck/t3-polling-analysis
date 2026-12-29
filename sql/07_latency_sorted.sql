select
	pis.run_id,
	pis.latency_ms
from p1_input_samples pis
where pis.run_id = 'R02'
order by pis.latency_ms asc;
