import pandas as pd

# Load the orders dataset
orders = pd.read_csv("data/raw/olist_orders_dataset.csv")

print("First 5 Rows:")
print(orders.head())

print("\nDataset Info:")
orders.info()

print("\nMissing Values:")
print(orders.isnull().sum())

print("\nUnique Values:")
print(orders.nunique())

print("\nColumns:")
print(orders.columns.tolist())