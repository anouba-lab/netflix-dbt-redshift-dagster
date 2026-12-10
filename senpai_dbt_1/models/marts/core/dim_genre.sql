{{ config(materialized='table') }}

WITH split AS (
    {{ split_to_rows(ref('stg_netflix_titles'), 'show_id', 'genres', 'genre_name') }}
)

SELECT
    md5(lower(genre_name)) as genre_key,
    min(genre_name)        as genre_name
FROM split
WHERE genre_name <> ''
GROUP BY 1