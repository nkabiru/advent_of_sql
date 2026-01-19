select * from cocoa_cars

select * from passengers

select
	passenger_name,
	array_agg(cocoa_cars.car_id) as available_cars
from
	passengers
inner join cocoa_cars on
	passengers.favorite_mixins && cocoa_cars.available_mixins
where
	cocoa_cars.car_id in (
	select
		car_id
	from
		cocoa_cars
	order by
		total_stock desc
	limit 3)
group by
	passenger_name