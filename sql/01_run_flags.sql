select
	count(*) as flagged_runs
from p1_runs pr
where coalesce(lower(trim(pr.valid_run)), '') not in ('true', '1')
	or coalesce(pr.js_errors_count, 0) > 0
	or trim(coalesce(pr.notes, '')) <> '';
