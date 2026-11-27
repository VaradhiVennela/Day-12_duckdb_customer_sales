
-- =====================================
-- 1. DATE DIMENSION
-- =====================================

INSERT INTO dim_date
SELECT
    CAST(STRFTIME(d, '%Y%m%d') AS INTEGER) AS date_key,
    d AS full_date,
    EXTRACT(DAY FROM d)::INTEGER AS day,
    EXTRACT(MONTH FROM d)::INTEGER AS month,
    EXTRACT(QUARTER FROM d)::INTEGER AS quarter,
    EXTRACT(YEAR FROM d)::INTEGER AS year
FROM (
    SELECT DISTINCT CAST(date AS DATE) AS d
    FROM staging_sales
    WHERE date IS NOT NULL
);


-- =====================================
-- 2. PRODUCT DIMENSION
-- =====================================

INSERT INTO dim_product
SELECT
    ROW_NUMBER() OVER (ORDER BY product_id)::INTEGER,
    product_id
FROM (
    SELECT DISTINCT product_id
    FROM staging_sales
    WHERE product_id IS NOT NULL
);


-- =====================================
-- 3. STORE DIMENSION
-- =====================================

INSERT INTO dim_store
SELECT
    ROW_NUMBER() OVER (ORDER BY store_id)::INTEGER,
    store_id
FROM (
    SELECT DISTINCT store_id
    FROM staging_sales
    WHERE store_id IS NOT NULL
);


-- =====================================
-- 4. VERIFY DIMENSIONS
-- =====================================

SELECT COUNT(*) AS total_dates FROM dim_date;

SELECT COUNT(*) AS total_products FROM dim_product;

SELECT COUNT(*) AS total_stores FROM dim_store;
