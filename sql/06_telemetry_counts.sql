select
	count(*) as total_rows,
	count(pt.cpu_pct) as cpu_rows,
	count(pt.rss_mb) as rss_rows,
	count(pt.js_heap_used_mb) as heap_rows,
	count(pt.tick_fired) as tick_rows
from p1_timeseries pt;
