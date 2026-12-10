{{ config(materialized='table') }}

select
    coalesce(primary_country, 'Unknown') as country,
    content_type,
    count(*)                             as total_titles
from {{ ref('stg_netflix_titles') }}
group by 1, 2