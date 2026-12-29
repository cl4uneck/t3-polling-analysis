select
	pis.run_id,
	pis.sample_idx,
	count(*) as num_of_rows
from p1_input_samples pis
group by
	pis.run_id, pis.sample_idx
having count(*) > 1;
