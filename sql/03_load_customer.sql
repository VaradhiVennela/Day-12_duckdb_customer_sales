
-- STEP 1: Check duplicate customer IDs

SELECT
    customer_id,
    COUNT(*) AS record_count
FROM staging_customers
GROUP BY customer_id
HAVING COUNT(*) > 1;


-- STEP 2: Insert customer dimension records

INSERT INTO dim_customer (
    customer_key,
    customer_id,
    age,
    gender,
    city,
    email,
    effective_start_date,
    effective_end_date,
    is_current
)
SELECT
    ROW_NUMBER() OVER (ORDER BY customer_id)::INTEGER,
    customer_id,
    age,
    gender,
    city,
    email,
    DATE '1900-01-01',
    NULL,
    TRUE
FROM staging_customers
WHERE customer_id IS NOT NULL;


-- STEP 3: Insert Unknown Customer

INSERT INTO dim_customer (
    customer_key,
    customer_id,
    age,
    gender,
    city,
    email,
    effective_start_date,
    effective_end_date,
    is_current
)
VALUES (
    0,
    NULL,
    NULL,
    'Unknown',
    'Unknown',
    NULL,
    DATE '1900-01-01',
    NULL,
    TRUE
);


-- STEP 4: Verify customer dimension

SELECT COUNT(*) AS total_customers
FROM dim_customer;

SELECT *
FROM dim_customer
LIMIT 10;
