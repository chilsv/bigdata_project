{{ config(
    materialized='external',
    location=env_var('BUCKET_NAME') ~ '/gold/movies_with_score.parquet',
    format='parquet'
) }}

SELECT
    m.* EXCLUDE (release_year),
    COALESCE(m.release_year, b.release_year) AS release_year,
    b.* EXCLUDE (imdb_id, release_year)
FROM {{ ref('stg_movies') }} AS m
INNER JOIN {{ ref('stg_bechdel') }} AS b
    ON m.imdb_id = b.imdb_id
