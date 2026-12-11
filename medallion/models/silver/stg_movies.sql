{{ config(
    materialized='external',
    location=env_var('BUCKET_NAME') ~ '/silver/stg_movies.parquet',
    format='parquet'
) }}

WITH raw_movies AS (
    SELECT *
    FROM read_csv(
        '{{ env_var("BUCKET_NAME") }}/bronze/movies.csv',
        header = true,
        strict_mode = false
    )
)

SELECT DISTINCT
    CAST(imdb_id AS VARCHAR) AS imdb_id,
    TRIM(title) AS title,
    CAST(release_date AS VARCHAR) AS release_date,
    CAST(year AS INTEGER) AS release_year,
    CAST(worldwide_gross_usd AS BIGINT) as worldwide_gross_usd,
    CAST(budget_usd AS BIGINT) as budget_usd,
    CAST(all_time_rank AS INTEGER) as all_time_rank,
    CAST(year_rank AS INTEGER) as year_rank,
    CAST(genres AS VARCHAR) as genres,
    * EXCLUDE (wikidata_id)
FROM raw_movies
WHERE imdb_id IS NOT NULL
