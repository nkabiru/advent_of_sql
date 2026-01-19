/*
 	Using the archive_records table, search both the title and description fields for the term "fly". 
	Make sure that you also match for words like "flying", "flight", etc. 
 	Boost the results where the term appears in the title and lastly, rank the results by relevance (most relevant first). 
 	Provide the elves the top 5 most relevant archived records back.
 */
with docs as (
select
	id,
	title,
	description,
	setweight(to_tsvector('english', title), 'A') || setweight(to_tsvector('english', description), 'B') as vec
from
	archive_records)
select
	title,
	description,
	ts_rank(vec, to_tsquery('english', 'fly:*')) as rank
from
	docs
where
	vec @@ to_tsquery('english', 'fly:*')
order by
	rank desc
limit 5