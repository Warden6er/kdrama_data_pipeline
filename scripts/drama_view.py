import pandas as pd
from config import AWS_KEY, AWS_SECRET_ACCESS_KEY

file_path = "s3://kdrama-dataset-prj/processed_parquet_data/kdrama_cleaned.parquet"

df = pd.read_parquet(
    file_path,
    engine="pyarrow",
    storage_options={
        "key": AWS_KEY,
        "secret": AWS_SECRET_ACCESS_KEY
    }
)

print(df.head())
print(df.dtypes)