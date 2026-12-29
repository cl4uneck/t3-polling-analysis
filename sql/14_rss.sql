select
	pr.config_id,
	avg(pr.rss_mb_start) as avg_rss_start,
	avg(pr.rss_mb_end) as avg_rss_end,
	avg(pr.rss_mb_delta) as avg_rss_delta,
	min(pr.rss_mb_delta) as min_rss_delta,
	max(pr.rss_mb_delta) as max_rss_delta,
	max(pr.rss_mb_delta) - min(pr.rss_mb_delta) as range_delta
from p1_runs pr
group by
	pr.config_id;
