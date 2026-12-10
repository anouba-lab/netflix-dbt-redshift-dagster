{{ config(materialized='table') }}

SELECT
    md5(show_id) AS title_key,
    show_id,
    title,
    content_type,
    rating,
    release_year,
    description
FROM {{ ref('stg_netflix_titles') }}