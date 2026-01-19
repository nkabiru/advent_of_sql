/*
Using the travel_manifests table, extract the passenger information from the XML data 
and produce a report that shows all of the departure times for "CARGO" vehicles that have more than 20 passengers booked. 
Include in the results:

- The vehicle_id
- The departure_time
- The total number of passengers on that departure
- Order the results by departure_time. 
*/
select
	vehicle_id,
	departure_time,
	count(*)
from
	travel_manifests
cross join lateral xmltable('/manifest/passengers/passenger' passing manifest_xml columns passenger_name text path 'name') as p
where
	vehicle_id ilike 'CARGO%'
group by
	vehicle_id,
	departure_time
having
	count(*) > 20
order by
	departure_time
