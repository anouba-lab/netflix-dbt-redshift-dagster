{{ config(materialized='table') }}

WITH split AS (
    {{ split_to_rows(ref('stg_netflix_titles'), 'show_id', 'director', 'director_name') }}
)

SELECT DISTINCT
    MD5(show_id)              AS title_key,
    MD5(LOWER(director_name)) AS director_key
FROM split
WHERE director_name <> ''