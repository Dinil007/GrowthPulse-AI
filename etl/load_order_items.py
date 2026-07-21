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

# Read order items CSV
order_items = pd.read_csv(
    "data/raw/olist_order_items_dataset.csv",
    parse_dates=["shipping_limit_date"]
)

print(f"Loaded CSV with {len(order_items)} rows")

# Insert into PostgreSQL
order_items.to_sql(
    name="order_items",
    con=engine,
    if_exists="append",
    index=False
)

print("✅ Order Items loaded successfully!")