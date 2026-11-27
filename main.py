
import duckdb
import pandas as pd

# Step 1: Connect to DuckDB
con = duckdb.connect("de04_warehouse.duckdb")

print("DuckDB connected successfully!")

version = con.execute("SELECT version()").fetchone()
print("DuckDB Version:", version[0])

# Step 2: Read datasets
customers = pd.read_csv("data/customer_data.csv")
sales = pd.read_csv("data/sales_data.csv")

# Step 3: Inspect customers
print("\nCUSTOMER DATA")
print("Shape:", customers.shape)
print("Columns:", customers.columns.tolist())
print(customers.head())

# Step 4: Inspect sales
print("\nSALES DATA")
print("Shape:", sales.shape)
print("Columns:", sales.columns.tolist())
print(sales.head())

# Step 5: Check missing values
print("\nCUSTOMER MISSING VALUES")
print(customers.isnull().sum())

print("\nSALES MISSING VALUES")
print(sales.isnull().sum())

# Step 6: Close connection
con.close()
