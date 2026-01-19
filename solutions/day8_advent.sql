with price_history as (
select
	product_id,
	price as current_price,
	lead(price) over w as previous_price,
	row_number() over w
from
	price_changes
	window w as (partition by product_id
order by
	effective_timestamp desc))
select
	product_name,
	current_price,
	previous_price,
	current_price - previous_price as price_change
from
	price_history
inner join products on
	products.product_id = price_history.product_id
where
	row_number = 1