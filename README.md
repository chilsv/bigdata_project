## Authors
- BIDÉ Ilan
- CHAOUI ROQI Ghali

## Prerequisites
.

## Dataset
### Movie Bechdel Test Scores
URL: https://www.kaggle.com/datasets/alisonyao/movie-bechdel-test-scores?resource=download&select=Bechdel_detailed.csv

License: Attribution-NonCommercial 4.0 International

Download date: 2026-11-30

Size: 798 kB

### Movies Box office

URL: https://www.scrapetable.com/datasets/movies?file=0

License: CC BY 4.0

Download date: 2026-12-09

Size: 836 kB

## Problem statement
Female representation in mainstream cinema is often measured by the Bechdel test, yet the film industry remains driven by budget and box-office performance, raising questions about the correlation between repersentation and finances.
Our project builds an ELT pipeline that extracts Bechdel test ratings for ~9,700 films from the Kaggle dataset and joins them with budget and worldwide data for ~4,650 box-office-reported films from a public scraped dataset.
The pipeline breaks down the data by decade, genre, and median budget and revenue for passing versus failing films.

## S3 paths
s3://user-i-bide-ece/bronze

s3://user-i-bide-ece/silver

s3://user-i-bide-ece/gold

s3://user-g-chaouiroqi-ece/bronze

s3://user-g-chaouiroqi-ece/silver

s3://user-g-chaouiroqi-ece/gold

## Procedure for reproduction
Set up the environment variables.
```bash
GIT_REPO_NAME="bigdata_project"
export BUCKET_NAME="s3://$KUBERNETES_NAMESPACE"
```

Clone the repository and enter into it.
``` bash
git clone https://github.com/chilsv/bigdata_project
cd bigdata_project
```


Copy the S3 crendtials and make sure they are valid.


Copy the raw data sets into the bronze folder in S3.
``` bash
aws s3 --profile 'default' cp data/Bechdel_detailed.csv "$BUCKET_NAME/bronze/bechdel.csv"
aws s3 --profile 'default' cp data/movies-box-office.csv "$BUCKET_NAME/bronze/movies.csv"
```

Install dbt from uv.
``` bash
uv add dbt-duckdb
```

Run the pipeline to create the final parquet file dataset in S3 (gold layer).
``` bash
uv run dbt run --project-dir ./medallion --profiles-dir ./medallion
```

We will join the two tables using the IMDB id of each movie. However, in the 'movies' table, this id is like 'tt10000000', while in the 'bechdel' table it is like 10000000.0.