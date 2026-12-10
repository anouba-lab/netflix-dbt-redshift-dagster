{{ config(materialized='table') }}

SELECT
    MD5(LOWER(COALESCE(primary_country, 'Unknown'))) AS country_key,
    MIN(COALESCE(primary_country, 'Unknown'))        AS country_name
FROM {{ ref('stg_netflix_titles') }}
GROUP BY 1