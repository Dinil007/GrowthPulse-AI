import pandas as pd

order_items = pd.read_csv("data/raw/olist_order_items_dataset.csv")

print("=" * 60)
print("FIRST 5 ROWS")
print("=" * 60)
print(order_items.head())

print("\n" + "=" * 60)
print("DATASET INFO")
print("=" * 60)
order_items.info()

print("\n" + "=" * 60)
print("MISSING VALUES")
print("=" * 60)
print(order_items.isnull().sum())

print("\n" + "=" * 60)
print("UNIQUE VALUES")
print("=" * 60)
print(order_items.nunique())

print("\n" + "=" * 60)
print("COLUMNS")
print("=" * 60)
print(order_items.columns.tolist())