"""
Data Cleaning Script
E-commerce Sales & Customer Insights Dashboard
Author: Atul Pandey
"""

import pandas as pd
import os

# ── Paths ──────────────────────────────────────────────────────────────────────
RAW_PATH       = "data/raw/superstore.csv"
PROCESSED_DIR  = "data/processed"
CLEANED_PATH   = os.path.join(PROCESSED_DIR, "cleaned_data.csv")


def load_data(path: str) -> pd.DataFrame:
    """Load raw CSV data."""
    print(f"[INFO] Loading data from: {path}")
    df = pd.read_csv(path, encoding="latin-1")
    print(f"[INFO] Shape: {df.shape}")
    return df


def clean_data(df: pd.DataFrame) -> pd.DataFrame:
    """Apply cleaning steps and return a cleaned DataFrame."""

    # 1. Drop missing values and duplicates
    before = len(df)
    df.dropna(inplace=True)
    df.drop_duplicates(inplace=True)
    after = len(df)
    print(f"[INFO] Removed {before - after} rows (nulls / duplicates)")

    # 2. Parse Order Date
    df["Order Date"] = pd.to_datetime(df["Order Date"], dayfirst=True)

    # 3. Extract useful date columns
    df["Year"]  = df["Order Date"].dt.year
    df["Month"] = df["Order Date"].dt.month
    df["Month_Name"] = df["Order Date"].dt.strftime("%B")

    # 4. Ensure numeric types
    for col in ["Sales", "Profit", "Quantity", "Discount"]:
        if col in df.columns:
            df[col] = pd.to_numeric(df[col], errors="coerce")

    # 5. Strip whitespace from string columns
    str_cols = df.select_dtypes(include="object").columns
    df[str_cols] = df[str_cols].apply(lambda c: c.str.strip())

    print("[INFO] Cleaning complete.")
    return df


def save_data(df: pd.DataFrame, path: str) -> None:
    """Save cleaned DataFrame to CSV."""
    os.makedirs(os.path.dirname(path), exist_ok=True)
    df.to_csv(path, index=False)
    print(f"[INFO] Cleaned data saved to: {path}")


def analyse(df: pd.DataFrame) -> None:
    """Print quick summary statistics."""
    print("\n── Quick Analysis ─────────────────────────────────")
    print(f"Total Sales  : ${df['Sales'].sum():,.2f}")
    print(f"Total Profit : ${df['Profit'].sum():,.2f}")

    print("\nTop 5 Products by Sales:")
    top_products = (
        df.groupby("Product Name")["Sales"]
        .sum()
        .sort_values(ascending=False)
        .head(5)
    )
    print(top_products.to_string())

    print("\nRegion-wise Sales:")
    print(df.groupby("Region")["Sales"].sum().sort_values(ascending=False).to_string())

    print("\nCategory-wise Sales:")
    print(df.groupby("Category")["Sales"].sum().sort_values(ascending=False).to_string())


if __name__ == "__main__":
    df = load_data(RAW_PATH)
    df = clean_data(df)
    save_data(df, CLEANED_PATH)
    analyse(df)
