with deleted as (
delete
from
	deliveries
where
	delivery_location in ('Volcano Rim', 'Drifting Igloo', 'Abandoned Lighthouse', 'The Vibes') returning *
)
insert
	into
	misdelivered_presents(id, child_name, delivery_location, gift_name, scheduled_at, flagged_at, reason)
select
	id,
	child_name,
	delivery_location,
	gift_name,
	scheduled_at,
	now() as flagged_at,
	'Invalid delivery location' as reason
from
	deleted