import pandas as pd

s3_path = "s3://kdrama-dataset-prj/raw_csv/kdrama.csv"

df = pd.read_csv(s3_path)
print(df.head())
print(df.info())

# Adding Placeholders in Data
df['Content Rating'] = df['Content Rating'].fillna('Unknown')
df['Director'] = df['Director'].fillna('Unknown')
df['Screenwriter'] = df['Screenwriter'].fillna('Unknown')
df['Production companies'] = df['Production companies'].fillna('Unknown')

# Strip trailing spaces for object dtype columns
object_columns = df.select_dtypes(include='object').columns
for column in object_columns:
    df[column] = df[column].str.strip()

# Turn selected columns to lowercase
selected_columns = ['Genre', 'Original Network', 'Aired On']

for upp_col in selected_columns:
    df[upp_col] = df[upp_col].str.lower()

# Aired Date Function cleaner

def split_aired_date_extract(aired_date):
    if '-' in aired_date:
        start_d, end_d  = aired_date.split('-')
        start_d = start_d.strip()
        end_d = end_d.strip()
    else:
        start_d = aired_date.strip()
        end_d = None 
    return pd.Series([start_d, end_d])


df[['Aired Start Date', 'Aired End Date']] = df['Aired Date'].apply(split_aired_date_extract) 

# Clean up extra whitespace before converting to datetime
df['Aired Start Date'] = df['Aired Start Date'].str.replace(r'\s+', ' ', regex=True)
df['Aired End Date'] = df['Aired End Date'].fillna('').str.replace(r'\s+', ' ', regex=True).replace('', None)

# Convert with explicit format
df['Aired Start Date'] = pd.to_datetime(df['Aired Start Date'], format='%b %d, %Y', errors='coerce')
df['Aired End Date'] = pd.to_datetime(df['Aired End Date'], format='%b %d, %Y', errors='coerce')

# Convert Aired Start Date and Aired End Date to datetime
df['Aired Start Date'] = pd.to_datetime(df['Aired Start Date'], errors='coerce')
df['Aired End Date'] = pd.to_datetime(df['Aired End Date'], errors='coerce')

# Replacing symbols and converting column data type
df['Rank Num'] = df['Rank'].str.replace('#', '').astype(int)
# df['Duration_min'] = df['Duration'].str.replace('min', '').astype(int)
df['Duration_min'] = df['Duration'].str.replace(r'\D', '', regex=True).astype(int)

# Aggregation Beginning
df['Duration_days'] = (df['Aired End Date'] - df['Aired Start Date']).dt.days

# Shaped columns for Athena, Power BI
shaped_df = df[['Name', 'Aired Start Date', 'Aired End Date', 
                'Year of release', 'Genre', 'Rating', 
                'Rank Num', 'Duration_min', 'Duration_days']]

avg_rating_by_genre = shaped_df.groupby('Genre')['Rating'].mean()

shows_per_year = shaped_df.groupby('Year of release')['Name'].count()

avg_duration_by_genre = shaped_df.groupby('Genre')['Duration_days'].mean()

# Write cleaned data as Parquet to S3
if not shaped_df.empty:
    shaped_df['Aired Start Date'] = shaped_df['Aired Start Date'].astype('datetime64[ns]')
    shaped_df['Aired End Date'] = shaped_df['Aired End Date'].astype('datetime64[ns]')
    
    shaped_df.to_parquet(
    "s3://kdrama-dataset-prj/processed_parquet_data/kdrama_cleaned.parquet", 
    engine='pyarrow', 
    index=False,
    use_deprecated_int96_timestamps=True
    )

    print('Writing Success')
else:
    print('Writing Failed')
