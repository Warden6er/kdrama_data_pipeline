CREATE OR REPLACE FILE FORMAT parquet_format
    TYPE = PARQUET;

CREATE OR REPLACE STAGE s3_parquet_stage
  URL = 's3://kdrama-dataset-prj/processed_parquet_data/'
  CREDENTIALS = (
    AWS_KEY_ID = $AWS_KEY_ID,
    AWS_SECRET_KEY = $AWS_SECRET_KEY
  )
  FILE_FORMAT = parquet_format;

CREATE DATABASE kdrama_db;
CREATE SCHEMA kdrama_db.drama_sch;