select
	count(*) as total_rows,
	count(pis.sample_idx) as sample_rows,
	count(pis.elapsed_ms) as elapsed_rows,
	count(pis.latency_ms) as latency_rows
from p1_input_samples pis;
