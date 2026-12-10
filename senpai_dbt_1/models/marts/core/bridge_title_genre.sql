{{ config(materialized='table') }}

WITH split AS (
    {{ split_to_rows(ref('stg_netflix_titles'), 'show_id', 'genres', 'genre_name') }}
)

SELECT DISTINCT
    MD5(show_id)           AS title_key,
    MD5(LOWER(genre_name)) AS genre_key
FROM split
WHERE genre_name <> ''