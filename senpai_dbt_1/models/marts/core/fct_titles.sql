{{ config(materialized='table') }}

WITH titles AS (
    SELECT * FROM {{ ref('stg_netflix_titles') }}
),

director_counts AS (
    SELECT 
        title_key, 
        COUNT(*) AS director_count
    FROM {{ ref('bridge_title_director') }}
    GROUP BY 1
),

genre_counts AS (
    SELECT title_key, count(*) AS genre_count
    FROM {{ ref('bridge_title_genre') }}
    GROUP BY 1
)

SELECT
    MD5(t.show_id)                                          AS title_key,
    MD5(LOWER(COALESCE(t.primary_country, 'Unknown')))      AS country_key,
    t.date_added,
    EXTRACT(year FROM t.date_added)                         AS year_added,
    t.release_year,
    CASE WHEN t.duration_unit = 'min' THEN t.duration_value END AS duration_minutes,
    CASE WHEN t.duration_unit LIKE 'Season%' THEN t.duration_value END AS seasons,
    EXTRACT(year FROM t.date_added) - t.release_year        AS years_to_netflix,
    COALESCE(d.director_count, 0)                           AS director_count,
    COALESCE(g.genre_count, 0)                              AS genre_count
FROM titles t
LEFT JOIN director_counts d ON MD5(t.show_id) = d.title_key
LEFT JOIN genre_counts g    ON MD5(t.show_id) = g.title_key