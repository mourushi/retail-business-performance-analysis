
-- PROJECT: Retail Business Performance Analysis
-- FILE: 01_data_exploration.sql
-- DATASET: UCI Online Retail Dataset
-- PURPOSE: Initial data exploration and understanding

-- 1. Preview the dataset
SELECT *
FROM online_retail
LIMIT 10;


-- 2. Check the total number of records
SELECT COUNT(*) AS total_records
FROM online_retail;


-- 3. Examine the date range
SELECT
    MIN(InvoiceDate) AS first_transaction,
    MAX(InvoiceDate) AS last_transaction
FROM online_retail;


-- 4. Identify unique customers
SELECT COUNT(DISTINCT CustomerID) AS unique_customers
FROM online_retail;


-- 5. Identify unique products
SELECT COUNT(DISTINCT StockCode) AS unique_products
FROM online_retail;


-- 6. Examine transactions by country
SELECT
    Country,
    COUNT(*) AS transaction_records
FROM online_retail
GROUP BY Country
ORDER BY transaction_records DESC;


-- 7. Identify missing values in key columns
SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN CustomerID IS NULL THEN 1 ELSE 0 END)
        AS missing_customer_ids,
    SUM(CASE WHEN Description IS NULL THEN 1 ELSE 0 END)
        AS missing_descriptions,
    SUM(CASE WHEN UnitPrice IS NULL THEN 1 ELSE 0 END)
        AS missing_unit_prices
FROM online_retail;
