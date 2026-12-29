select
	pr.config_id,
	avg(pr.js_heap_used_mb_avg) as avg_js,
	avg(pr.js_heap_used_mb_peak) as avg_peak_js,
	max(pr.js_heap_used_mb_peak) as max_peak_js
from p1_runs pr
group by
	config_id
order by
	avg_js desc;
