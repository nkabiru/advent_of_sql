/*Calculate the 7-day rolling average behavior score for each child. 
 * Identify any child whose rolling average drops below 0. 
 * For those children with a rolling average below 0, return the child_id, child_name, behavior_date (this will be the latest date in the 7-day rolling average), and the calculated 7-day rolling average. 
 * Only include results with a behavior_date of December 7, 2025 or later, ensuring that each rolling average is based on a full 7 days of data.
Order the results by behavior_date and then child_name.
*/
with rolling_averages as (
select
	child_id,
	child_name,
	behavior_date,
	score,
	avg(score) over (partition by child_id
order by
	behavior_date asc rows between 6 preceding and current row)
from
	behavior_logs
)
select
	child_id,
	child_name,
	behavior_date,
	avg
from
	rolling_averages
where
	avg < 0
	and behavior_date >= '2025-12-07'
order by
	behavior_date,
	child_name