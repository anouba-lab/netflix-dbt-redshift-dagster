{{ config(materialized='table') }}

select
    content_type,
    count(*)                                              as total_titles,
    min(release_year)                                     as earliest_release_year,
    max(release_year)                                     as latest_release_year,
    round(avg(case when duration_unit = 'min' then duration_value end), 1) as avg_movie_minutes,
    round(avg(case when duration_unit like 'Season%' then duration_value end), 1) as avg_tv_seasons
from {{ ref('stg_netflix_titles') }}
group by 1