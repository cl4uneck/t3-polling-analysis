select
	pr.config_id,
	avg(pr.http_requests_count) as avg_req,
	avg(pr.ws_messages_count) as avg_ws
from p1_runs pr
group by config_id;
