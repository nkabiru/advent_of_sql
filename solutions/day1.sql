select
	lower(trim(raw_wish)) as wish,
	count(child_name) as count
from
	wish_list
group by
	1
order by 2 desc