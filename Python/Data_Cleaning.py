import pandas as pd

# Load dataset
df = pd.read_csv("DataSet/Project Data - Retail Store.csv", encoding="cp1252")

# Display first 5 rows
print("First 5 Rows:")
print(df.head())

# Check rows and columns
print("\nDataset Shape:")
print(df.shape)

# Check missing values
print("\nMissing Values:")
print(df.isnull().sum())

print("\nTotal Missing Values:")
print(df.isnull().sum().sum())

# Check duplicate rows
print("\nDuplicate Rows:")
print(df.duplicated().sum())

# Check data types
print("\nData Types:")
print(df.dtypes)

# Check unique values
print("\nCategory Values:")
print(df["Category"].unique())

print("\nSegment Values:")
print(df["Segment"].unique())

print("\nRegion Values:")
print(df["Region"].unique())

print("\nShip Mode Values:")
print(df["Ship Mode"].unique())

# Check date values
print("\nOrder Dates:")
print(df["Order Date"].head(10))

print("\nShip Dates:")
print(df["Ship Date"].head(10))

# Display column names
print("\nColumn Names:")
print(df.columns)

print("Before Cleaning:")
print(df.columns)

df.columns = df.columns.str.strip().str.lower().str.replace(" ", "_")

print("After Cleaning:")
print(df.columns)

for column in df.select_dtypes(include="object").columns:
    df[column] = df[column].str.strip()
    print(df.head())


#Data values checks
print("Order Date:")
print(df["order_date"].head(10))

print("Ship Date:")
print(df["ship_date"].head(10))

#Monthly dataset analysis
df["order_date"] = pd.to_datetime(df["order_date"], format="mixed")

df["ship_date"] = pd.to_datetime(df["ship_date"], format="mixed")

print(df[["order_date", "ship_date"]].head())


#Numeric value validation
print("Sales:")
print(df["sales"].describe())

print("Profit:")
print(df["profit"].describe())

print("Quantity:")
print(df["quantity"].describe())

print("Discount:")
print(df["discount"].describe())


#Invalid values check
print("Invalid Quantity:")
print(df[df["quantity"] <= 0])

print("Invalid Discount:")
print(df[(df["discount"] < 0) | (df["discount"] > 1)])

print("Negative Sales:")
print(df[df["sales"] < 0])

#Outliers check
print("Sales Outliers:")
Q1 = df["sales"].quantile(0.25)
Q3 = df["sales"].quantile(0.75)

IQR = Q3 - Q1

lower_limit = Q1 - 1.5 * IQR
upper_limit = Q3 + 1.5 * IQR

outliers = df[(df["sales"] < lower_limit) | (df["sales"] > upper_limit)]

print("Total Sales Outliers:", len(outliers))

#Save cleaning CSV
df.to_csv("retail_sales_cleaned_new.csv", index=False)

print("Cleaned Dataset Saved Successfully!")
print(df.shape)


#Check cleaned file

check_df = pd.read_csv("retail_sales_cleaned_new.csv")
print(check_df.shape)

import os

print(os.getcwd())
print(os.path.abspath("retail_sales_cleaned_new.csv"))

