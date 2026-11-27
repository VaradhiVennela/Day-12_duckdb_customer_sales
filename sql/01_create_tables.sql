
-- 1. Customer Dimension (SCD Type 2)
CREATE TABLE IF NOT EXISTS dim_customer (
    customer_key INTEGER PRIMARY KEY,
    customer_id VARCHAR,
    age INTEGER,
    gender VARCHAR,
    city VARCHAR,
    email VARCHAR,
    effective_start_date DATE,
    effective_end_date DATE,
    is_current BOOLEAN
);

-- 2. Date Dimension
CREATE TABLE IF NOT EXISTS dim_date (
    date_key INTEGER PRIMARY KEY,
    full_date DATE,
    day INTEGER,
    month INTEGER,
    quarter INTEGER,
    year INTEGER
);

-- 3. Product Dimension
CREATE TABLE IF NOT EXISTS dim_product (
    product_key INTEGER PRIMARY KEY,
    product_id VARCHAR UNIQUE
);

-- 4. Store Dimension
CREATE TABLE IF NOT EXISTS dim_store (
    store_key INTEGER PRIMARY KEY,
    store_id VARCHAR UNIQUE
);

-- 5. Sales Fact Table
CREATE TABLE IF NOT EXISTS fact_sales (
    transaction_id VARCHAR PRIMARY KEY,
    customer_key INTEGER,
    date_key INTEGER,
    product_key INTEGER,
    store_key INTEGER,
    quantity INTEGER,
    discount DOUBLE,
    returned BOOLEAN
);
