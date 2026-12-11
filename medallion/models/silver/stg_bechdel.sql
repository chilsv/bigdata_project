{{ config(
    materialized='external',
    location=env_var('BUCKET_NAME') ~ '/silver/stg_bechdel.parquet',
    format='parquet'
) }}

WITH raw_bechdel AS (
    SELECT *
    FROM read_csv(
        '{{ env_var("BUCKET_NAME") }}/bronze/bechdel.csv',
        header = true,
        strict_mode = false
    )
)

SELECT DISTINCT
    'tt' || CAST(CAST(imdbid AS INT) AS VARCHAR) AS imdb_id,
    TRIM(title) AS title,
    CAST(year AS INTEGER) AS release_year,
    CAST(rating AS INTEGER) AS bechdel_score,
    * EXCLUDE (id, submitterid, date, visible)
FROM raw_bechdel
WHERE imdbid IS NOT NULL
