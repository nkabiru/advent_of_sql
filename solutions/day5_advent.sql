with ranked as (
select
	user_name,
	artist,
	count(*) as play_count,
	row_number() over(partition by user_name order by count(*) desc, artist asc) as rank
from
	listening_logs
group by
	user_name,
	artist
order by
	user_name,
	3 desc)
select * from ranked where rank <= 3