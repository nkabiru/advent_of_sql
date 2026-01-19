/*
 * Build a report using the orders table that shows the latest order for each customer, along with their requested shipping method, gift wrap choice (as true or false), and the risk flag in separate columns. 
 * Order the report by the most recent order first so Evergreen Market can reach out to them ASAP.
*/

with ordered_orders as (
select
	customer_id,
	created_at,
	order_data,
	row_number() over (partition by customer_id
order by
	created_at desc)
from
	orders)
select
	customer_id,
	order_data->'shipping'->>'method' as shipping_method,
	(order_data->'gift'->'wrapped')::boolean as wrap_gift,
	order_data->'risk'->>'flag' as risk_flag
from
	ordered_orders
where
	row_number = 1
order by
	created_at desc