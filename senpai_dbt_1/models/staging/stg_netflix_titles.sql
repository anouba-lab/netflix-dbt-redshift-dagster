{{ config(materialized='view') }}

with source as (

    select * from {{ ref('raw_netflix_titles') }}

),

cleaned as (

    select
        show_id,
        type                                         as content_type,
        trim(title)                                  as title,
        nullif(trim(director), '')                   as director,
        nullif(trim("cast"), '')                     as cast_members,
        nullif(trim(split_part(country, ',', 1)), '') as primary_country,
        case
            when nullif(trim(date_added), '') is not null
            then to_date(trim(date_added), 'Month DD, YYYY')
        end                                          as date_added,
        cast(release_year as integer)                as release_year,

        -- a few rows in this dataset have the duration in the rating column
        case when rating like '%min' then null else nullif(trim(rating), '') end as rating,
        case when rating like '%min' and duration is null then rating else duration end as duration_raw,

        listed_in                                    as genres,
        description
    from source
    where show_id is not null

)

select
    *,
    cast(split_part(duration_raw, ' ', 1) as integer) as duration_value,
    split_part(duration_raw, ' ', 2)                  as duration_unit
from cleaned