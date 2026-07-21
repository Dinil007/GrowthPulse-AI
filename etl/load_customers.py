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

# Read customers CSV
customers = pd.read_csv("data/raw/olist_customers_dataset.csv")

print(f"Loaded CSV with {len(customers)} rows")

# Insert into PostgreSQL
customers.to_sql(
    name="customers",
    con=engine,
    if_exists="append",
    index=False
)

print("✅ Customers loaded successfully!")