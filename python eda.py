# ============================================================
# AMAZON SALES DATA — DATA CLEANING & PREPARATION
# ============================================================

# 1. IMPORT LIBRARIES
# ============================================================

import pandas as pd
import numpy as np


# 2. LOAD DATASET
# ============================================================

df = pd.read_csv("Amazon.csv")


# 3. INITIAL DATA INSPECTION
# ============================================================

print("Initial Dataset Shape:", df.shape)

print("\nColumn Names:")
print(df.columns.tolist())

print("\nData Types:")
print(df.dtypes)

print("\nFirst 5 Rows:")
print(df.head())


# 4. REMOVE UNNECESSARY INDEX COLUMN
# ============================================================

if "index" in df.columns:
    df = df.drop(columns=["index"])


# 5. CLEAN COLUMN NAMES
# ============================================================

df.columns = (
    df.columns
    .str.strip()
    .str.lower()
    .str.replace(" ", "_")
    .str.replace("-", "_")
)

print("\nCleaned Column Names:")
print(df.columns.tolist())


# 6. CHECK DUPLICATE ROWS
# ============================================================

print("\nDuplicate Rows Before Cleaning:")
print(df.duplicated().sum())


# 7. REMOVE DUPLICATE ROWS
# ============================================================

df = df.drop_duplicates().reset_index(drop=True)

print("\nDuplicate Rows After Cleaning:")
print(df.duplicated().sum())


# 8. CHECK MISSING VALUES
# ============================================================

print("\nMissing Values:")
missing_values = df.isnull().sum()

print(
    missing_values[
        missing_values > 0
    ]
)


# 9. MISSING VALUE PERCENTAGE
# ============================================================

missing_percentage = (
    df.isnull().sum()
    / len(df)
    * 100
).sort_values(ascending=False)

print("\nMissing Value Percentage:")
print(
    missing_percentage[
        missing_percentage > 0
    ]
)


# 10. CONVERT DATE COLUMN
# ============================================================

if "date" in df.columns:

    df["date"] = pd.to_datetime(
        df["date"],
        errors="coerce"
    )


# 11. CONVERT NUMERIC COLUMNS
# ============================================================

numeric_columns = [
    "qty",
    "amount",
    "ship_postal_code"
]

for col in numeric_columns:

    if col in df.columns:

        df[col] = pd.to_numeric(
            df[col],
            errors="coerce"
        )


# 12. CLEAN TEXT COLUMNS
# ============================================================

text_columns = df.select_dtypes(
    include=["object", "string"]
).columns

for col in text_columns:

    df[col] = (
        df[col]
        .astype("string")
        .str.strip()
    )


# 13. HANDLE MISSING CATEGORICAL VALUES
# ============================================================

categorical_columns = [
    "status",
    "fulfilment",
    "sales_channel",
    "ship_service_level",
    "category",
    "size",
    "courier_status",
    "ship_city",
    "ship_state",
    "ship_country",
    "fulfilled_by"
]

for col in categorical_columns:

    if col in df.columns:

        df[col] = df[col].fillna("Unknown")


# 14. HANDLE MISSING NUMERIC VALUES
# ============================================================

numeric_fill_columns = [
    "qty",
    "amount"
]

for col in numeric_fill_columns:

    if col in df.columns:

        df[col] = df[col].fillna(0)


# 15. CLEAN POSTAL CODE
# ============================================================

if "ship_postal_code" in df.columns:

    df["ship_postal_code"] = (
        pd.to_numeric(
            df["ship_postal_code"],
            errors="coerce"
        )
        .astype("Int64")
    )


# 16. CREATE DATE FEATURES
# ============================================================

if "date" in df.columns:

    df["year"] = df["date"].dt.year

    df["month"] = df["date"].dt.month

    df["month_name"] = (
        df["date"]
        .dt.month_name()
    )


# 17. FINAL MISSING VALUE CHECK
# ============================================================

print("\nFinal Missing Values:")

remaining_missing = df.isnull().sum()

print(
    remaining_missing[
        remaining_missing > 0
    ]
)


# 18. FINAL DUPLICATE CHECK
# ============================================================

print(
    "\nRemaining Duplicate Rows:",
    df.duplicated().sum()
)


# 19. FINAL DATASET INFORMATION
# ============================================================

print(
    "\nFinal Dataset Shape:",
    df.shape
)

print("\nFinal Data Types:")
print(df.dtypes)


# 20. DISPLAY CLEANED DATA
# ============================================================

print("\nCleaned Dataset Preview:")

print(df.head(10))


# 21. SAVE CLEANED DATASET
# ============================================================

df.to_csv(
    "Amazon.csv",
    index=False
)


# 22. CONFIRMATION
# ============================================================

print(
    "\n=================================================="
)

print(
    "Cleaning completed successfully!"
)

print(
    "Cleaned file saved as: amazon_sales_cleaned.csv"
)

print(
    "Final rows:",
    len(df)
)

print(
    "Final columns:",
    len(df.columns)
)

print(
    "=================================================="
)