
import duckdb

con = duckdb.connect("de04_warehouse.duckdb")

try:
    with open("sql/04_load_dimensions.sql", "r") as file:
        sql_script = file.read()

    con.execute("BEGIN TRANSACTION")
    con.execute(sql_script)
    con.execute("COMMIT")

    print("All remaining dimensions loaded successfully!")

    for table in ["dim_date", "dim_product", "dim_store"]:
        count = con.execute(
            f"SELECT COUNT(*) FROM {table}"
        ).fetchone()[0]

        print(f"{table}: {count} records")

except Exception as e:
    con.execute("ROLLBACK")
    print("Loading failed:", e)

finally:
    con.close()
