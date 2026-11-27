
import duckdb

con = duckdb.connect("de04_warehouse.duckdb")

# Execute DDL file
with open("sql/01_create_tables.sql", "r") as file:
    sql_script = file.read()

con.execute(sql_script)

print("All warehouse tables created successfully!")

# Verify tables
tables = con.execute("SHOW TABLES").fetchall()

print("\nTables in DuckDB:")
for table in tables:
    print(table[0])

con.close()
