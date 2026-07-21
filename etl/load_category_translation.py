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

# Read category translation CSV
categories = pd.read_csv(
    "data/raw/product_category_name_translation.csv"
)

print(f"Loaded CSV with {len(categories)} rows")

# Insert into PostgreSQL
categories.to_sql(
    name="category_translation",
    con=engine,
    if_exists="append",
    index=False
)

print("✅ Category Translation loaded successfully!")