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

# Read sellers CSV
sellers = pd.read_csv("data/raw/olist_sellers_dataset.csv")

print(f"Loaded CSV with {len(sellers)} rows")

# Insert into PostgreSQL
sellers.to_sql(
    name="sellers",
    con=engine,
    if_exists="append",
    index=False
)

print("✅ Sellers loaded successfully!")