import pandas as pd
import numpy as np
import os

DATA_DIR = "../mutual_fund_project/data/raw"

csv_files = [
    f for f in os.listdir(DATA_DIR)
    if f.endswith(".csv")
]


print(csv_files)

datasets = {}

for file in csv_files:
    path = os.path.join(DATA_DIR, file)

    df = pd.read_csv(path)

    datasets[file] = df

    print("-"*80)
    print(file)

    print("\nShape")
    print(df.shape)

    print("\nData Types")
    print(df.dtypes)

    print("\nHead")
    print(df.head())

    print("\nMissing Values")
    print(df.isnull().sum())



for name, df in datasets.items():

    print("="*80)
    print(name)

    if df.duplicated().sum():
        print("Duplicate rows:", df.duplicated().sum())

    if df.isnull().sum().sum():
        print("Contains Missing Values")

    object_cols = df.select_dtypes(include="object").columns

    for col in object_cols:
        if df[col].astype(str).str.contains(r"\?").sum():
            print(f"Question marks found in {col}")

    print()