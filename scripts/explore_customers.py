import pandas as pd

# Load the customers dataset
customers = pd.read_csv("data/raw/olist_customers_dataset.csv")

# Show the first 5 rows
print("First 5 Rows:")
print(customers.head())

# Dataset information
print("\nDataset Info:")
customers.info()

# Missing values
print("\nMissing Values:")
print(customers.isnull().sum())

# Number of unique values
print("\nUnique Values:")
print(customers.nunique())

# Column names
print("\nColumns:")
print(customers.columns.tolist())
