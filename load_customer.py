
import duckdb

con = duckdb.connect("de04_warehouse.duckdb")

with open("sql/03_load_customer.sql", "r") as file:
    sql_script = file.read()

# Execute customer loading SQL
con.execute(sql_script)

print("Customer dimension loaded successfully!")

# Verify total records
count = con.execute(
    "SELECT COUNT(*) FROM dim_customer"
).fetchone()[0]

print("Total customer dimension records:", count)

# Verify current records
current = con.execute("""
    SELECT COUNT(*)
    FROM dim_customer
    WHERE is_current = TRUE
""").fetchone()[0]

print("Current customer records:", current)

con.close()
