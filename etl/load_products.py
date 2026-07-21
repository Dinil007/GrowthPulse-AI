import os
import pandas as pd
from sqlalchemy import create_engine
from dotenv import load_dotenv

# Load environment variables
load_dotenv()

# PostgreSQL connection
engine = create_engine(
    f"postgresql+psycopg2://{os.getenv('DB_USER')}:{os.getenv('DB_PASSWORD')}@"
    f"{os.getenv('DB_HOST')}:{os.getenv('DB_PORT')}/{os.getenv('DB_NAME')}"
)

# Read products CSV
products = pd.read_csv("data/raw/olist_products_dataset.csv")

# Rename columns to match PostgreSQL table
products.rename(columns={
    "product_name_lenght": "product_name_length",
    "product_description_lenght": "product_description_length"
}, inplace=True)

print(f"Loaded CSV with {len(products)} rows")

# Insert into PostgreSQL (replace table on re-run to avoid duplicate key errors)
products.to_sql(
    name="products",
    con=engine,
    if_exists="replace",
    index=False
)

print("SUCCESS: Products loaded successfully!")