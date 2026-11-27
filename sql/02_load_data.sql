
-- STEP 1: Load source customers into staging

CREATE OR REPLACE TABLE staging_customers AS
SELECT *
FROM read_csv_auto('data/customer_data.csv');


-- STEP 2: Load source sales into staging

CREATE OR REPLACE TABLE staging_sales AS
SELECT *
FROM read_csv_auto('data/sales_data.csv');


-- STEP 3: Check staging record counts

SELECT COUNT(*) AS customer_count
FROM staging_customers;

SELECT COUNT(*) AS sales_count
FROM staging_sales;
