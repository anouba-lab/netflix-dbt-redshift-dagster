{{ config(materialized='table') }}

select
    release_year,
    content_type,
    count(*) as total_titles
from {{ ref('stg_netflix_titles') }}
where release_year >= 2000
group by 1, 2