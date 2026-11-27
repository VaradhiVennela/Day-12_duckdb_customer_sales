
import duckdb

con = duckdb.connect("de04_warehouse.duckdb")

with open("sql/02_load_data.sql", "r") as file:
    sql_script = file.read()

con.execute(sql_script)

print("Staging tables loaded successfully!")

print("\nCustomer staging count:")
print(con.execute(
    "SELECT COUNT(*) FROM staging_customers"
).fetchone()[0])

print("\nSales staging count:")
print(con.execute(
    "SELECT COUNT(*) FROM staging_sales"
).fetchone()[0])

con.close()
