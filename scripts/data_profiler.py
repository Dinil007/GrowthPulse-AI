import pandas as pd
from pathlib import Path

def profile_dataset(file_path):
    df = pd.read_csv(file_path)

    print("=" * 70)
    print(f"Dataset: {Path(file_path).name}")
    print("=" * 70)

    print("\nShape:")
    print(df.shape)

    print("\nColumns:")
    print(df.columns.tolist())

    print("\nData Types:")
    print(df.dtypes)

    print("\nFirst 5 Rows:")
    print(df.head())

    print("\nMissing Values:")
    print(df.isnull().sum())

    print("\nUnique Values:")
    print(df.nunique())

    print("\nDuplicate Rows:")
    print(df.duplicated().sum())

    print("\nMemory Usage:")
    print(df.memory_usage(deep=True))

if __name__ == "__main__":
    file_path = input("Enter CSV file path: ").strip()
    profile_dataset(file_path)