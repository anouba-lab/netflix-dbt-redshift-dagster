{{ config(materialized='table') }}

WITH split AS (
    {{ split_to_rows(ref('stg_netflix_titles'), 'show_id', 'director', 'director_name') }}
)

SELECT
    MD5(LOWER(director_name)) AS director_key,
    MIN(director_name)        AS director_name
FROM split
WHERE director_name <> ''
GROUP BY 1