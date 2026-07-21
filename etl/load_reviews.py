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

# Read reviews CSV
reviews = pd.read_csv(
    "data/raw/olist_order_reviews_dataset.csv",
    parse_dates=[
        "review_creation_date",
        "review_answer_timestamp"
    ]
)

print(f"Loaded CSV with {len(reviews)} rows")

# Insert into PostgreSQL
reviews.to_sql(
    name="reviews",
    con=engine,
    if_exists="append",
    index=False
)

print("✅ Reviews loaded successfully!")