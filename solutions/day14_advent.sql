/*Find all the possible routes from Jake's Lift to Maverick. None of the possible routes will take more than 12 connections.*/
with recursive mp as (
select
	'Jake''s Lift' as current_node,
	1 as segment_count,
	'Jake''s Lift' as path
union all
select
	mn.to_node,
	mp.segment_count + 1,
	mp.path || ' -> ' || mn.to_node
from
	mp
join mountain_network mn on
	mn.from_node = mp.current_node
where
	 mp.path not like '%' || mn.to_node || '%'
)
select
	*
from
	mp
where
	current_node = 'Maverick'