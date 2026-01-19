select * from hotline_messages hm where transcript ilike '%sorry%';

update hotline_messages hm set status = 'approved' where transcript ilike '%sorry%';

delete
from
	hotline_messages hm
where
	tag in ('penguin prank', 'time-loop advisory', 'possible dragon', 'nonsense alert')
	or
	caller_name = 'Test Caller';

select
	count(*) filter (where status = 'approved') as approved,
	count(*) filter (where status is null) as needs_review
from
	hotline_messages hm