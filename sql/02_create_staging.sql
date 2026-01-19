CREATE OR REPLACE TABLE staging_data(
    "NAME" TEXT,
    "Aired Start Date" TIMESTAMP_NTZ,
    "Aired End Date" TIMESTAMP_NTZ,
    "Year of release" INT,
    "Genre" TEXT,
    "Rating" NUMBER,
    "Rank Num" INT,
    "Duration_min" INT,
    "Duration_days" NUMBER
);

COPY INTO staging_data
FROM @s3_parquet_stage
FILE_FORMAT = parquet_format
MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE;