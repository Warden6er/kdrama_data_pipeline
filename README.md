# kdrama_data_pipeline
End-to-end K-Drama data analytics pipeline: Python ETL for data cleaning  and transformation, genre explosion in Snowflake using star schema with  bridge tables for many-to-many relationships, and Power BI-ready views  for dashboard analytics.

Project Architecture
Data Flow

Source: Raw CSV file in AWS S3 (s3://kdrama-dataset-prj/raw_csv/kdrama.csv)
a) Python Transformation:
  - Date parsing and cleaning (handles inconsistent spacing)
  - Data type conversions
  - Data validation and standardization
  - Missing value handling
  - Duration calculations
b) Storage: Parquet format in S3 (s3://kdrama-dataset-prj/processed_parquet_data/)
c) Snowflake Loading: Staging table with comma-separated genres
d) Snowflake Transformation:
  - Star schema creation
  - Genre normalization via bridge table
  - Many-to-many relationship handling
e) Visualization: Pre-built SQL views for Power BI

Features

✅ Python-based data cleaning and standardization
✅ Handles date parsing with inconsistent formatting
✅ Timezone-aware timestamp handling (INT96) for Snowflake compatibility
✅ Star schema with bridge table for multi-genre shows
✅ SQL-based analytics views
✅ Data quality validation

Stack

Language: Python 3.x
Data Processing: Pandas
Storage: AWS S3, Parquet format (PyArrow)
Data Warehouse: Snowflake
Visualization: Power BI
Libraries: pandas, pyarrow, s3fs


Database Schema

Star Schema Design
fact_shows (1 row per show)

├── show_id (PK, AUTOINCREMENT)

├── name

├── rating

├── rank_num

├── duration_min

├── duration_days

├── year_of_release

├── aired_start_date

└── aired_end_date


dim_genre (1 row per genre)

├── genre_key (PK, AUTOINCREMENT)

└── genre_name

bridge_show_genre (many-to-many)

├── show_id (FK → fact_shows)

└── genre_key (FK → dim_genre)

├── PRIMARY KEY (show_id, genre_key)


kdrama-data-pipeline/

├── raw-csv/
│   └── kdrama.csv          # Sample input data

├── scripts/
│   ├── drama.py          # Python ETL script
│   └── config.py         # Configuration settings
│    └──drama_view.py     # Explore Parquet file

├── sql/
│   ├── 01_setup_snowflake.sql     # Initial setup (file format, stage, database)
│   ├── 02_create_staging.sql      # Staging table creation
│   ├── 03_create_star_schema.sql  # Star schema tables
│   ├── 04_populate_tables.sql     # Data loading
│   └── 05_create_views.sql        # Analytics views

├── requirements.txt               # Python dependencies

└── README.md   

Requirements
Python Dependencies (requirements.txt)
- pandas>=1.5.0
- pyarrow>=10.0.0
- s3fs>=2023.1.0
- boto3>=1.26.0

Setup Instructions
Prerequisites

- Python 3.8+
- AWS Account (for S3)
- Snowflake Account
- Power BI Desktop (optional, for visualization)

Installation
1. Clone the Repository
- git clone https://github.com/yourusername/kdrama-data-pipeline.git
- cd kdrama-data-pipeline
2. Install Python Dependencies
 - pip install -r requirements.txt
3. Configure AWS Credentials
- aws configure



Running the Pipeline

Step 1: Python Data Transformation

Run the Python ETL script:

  python scripts/drama.py
  
What this does:
- Reads CSV from S3
- Cleans and validates data
- Parses dates with format: '%b %d, %Y'
- Handles missing values
- Calculates duration metrics
- Writes cleaned data to Parquet with use_deprecated_int96_timestamps=True


