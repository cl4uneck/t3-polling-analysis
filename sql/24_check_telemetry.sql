with raw as (
	select
		pt.run_id,
		pt.rss_mb,
		row_number() over (partition by pt.run_id order by pt.elapsed_s desc) as position,
		avg(pt.js_heap_used_mb) over (partition by pt.run_id) as avg_js,
		max(pt.js_heap_used_mb) over (partition by pt.run_id) as peak_js,
		sum(pt.tick_fired) over (partition by pt.run_id) as ticks
	from p1_timeseries pt
)
select
	pr.run_id,
	r.ticks - pr.monitor_ticks_observed as diff_ticks,
	round(r.avg_js - pr.js_heap_used_mb_avg, 6) as diff_avg_js,
	round(r.peak_js - pr.js_heap_used_mb_peak, 6) as diff_peak_js,
	round(r.rss_mb - pr.rss_mb_end, 6) as diff_rss_end,
	round(pr.rss_mb_end - pr.rss_mb_start - pr.rss_mb_delta, 6) as diff_rss_delta
from raw r
	join p1_runs pr on r.run_id = pr.run_id
where r.position = 1
order by pr.run_id;
