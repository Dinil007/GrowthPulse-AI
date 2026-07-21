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

# Read payments CSV
payments = pd.read_csv("data/raw/olist_order_payments_dataset.csv")

print(f"Loaded CSV with {len(payments)} rows")

# Insert into PostgreSQL
payments.to_sql(
    name="payments",
    con=engine,
    if_exists="append",
    index=False
)

print("✅ Payments loaded successfully!")