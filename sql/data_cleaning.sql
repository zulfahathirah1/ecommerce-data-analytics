-- Create an empty cleaned table with the required columns
CREATE TABLE online_retail_cleaned AS
SELECT
    ROW_NUMBER() OVER () AS row_id,
    "InvoiceNo",
    "StockCode",
    "Description",
    "Quantity",
    "InvoiceDate",
    "UnitPrice",
    "CustomerID",
    "Country",
    ("Quantity" * "UnitPrice") AS revenue,
    CASE
        WHEN "InvoiceNo" LIKE 'C%' THEN 'cancellation'
        WHEN "InvoiceNo" LIKE 'A%' THEN 'adjustment'
        ELSE 'regular'
    END AS invoice_type,
    CASE
        WHEN "UnitPrice" > 0 THEN 'paid'
        WHEN "UnitPrice" = 0 THEN 'zero_price'
        ELSE 'negative_price'
    END AS price_type
FROM stg_online_retail
WITH NO DATA;

-- Insert distinct source records into the cleaned table
INSERT INTO online_retail_cleaned (
    row_id,
    "InvoiceNo",
    "StockCode",
    "Description",
    "Quantity",
    "InvoiceDate",
    "UnitPrice",
    "CustomerID",
    "Country",
    revenue,
    invoice_type,
    price_type
)
SELECT
    ROW_NUMBER() OVER (
        ORDER BY
            "InvoiceNo",
            "StockCode",
            "InvoiceDate",
            "Quantity",
            "UnitPrice"
    ) AS row_id,
    "InvoiceNo",
    "StockCode",
    "Description",
    "Quantity",
    "InvoiceDate",
    "UnitPrice",
    "CustomerID",
    "Country",
    ("Quantity" * "UnitPrice") AS revenue,
    CASE
        WHEN "InvoiceNo" LIKE 'C%' THEN 'cancellation'
        WHEN "InvoiceNo" LIKE 'A%' THEN 'adjustment'
        ELSE 'regular'
    END AS invoice_type,
    CASE
        WHEN "UnitPrice" > 0 THEN 'paid'
        WHEN "UnitPrice" = 0 THEN 'zero_price'
        ELSE 'negative_price'
    END AS price_type
FROM (
    SELECT DISTINCT
        "InvoiceNo",
        "StockCode",
        "Description",
        "Quantity",
        "InvoiceDate",
        "UnitPrice",
        "CustomerID",
        "Country"
    FROM stg_online_retail
) AS distinct_records;

-- Validate cleaned table row count and row identifier uniqueness
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT row_id) AS unique_row_ids,
    MIN(row_id) AS minimum_row_id,
    MAX(row_id) AS maximum_row_id
FROM online_retail_cleaned;

-- Validate revenue calculation for all cleaned records
SELECT
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (
        WHERE revenue <> ("Quantity" * "UnitPrice")
    ) AS incorrect_revenue_rows,
    COUNT(*) FILTER (
        WHERE revenue IS NULL
    ) AS null_revenue_rows
FROM online_retail_cleaned;

-- Validate invoice and price classifications
SELECT
    invoice_type,
    price_type,
    COUNT(*) AS total_records
FROM online_retail_cleaned
GROUP BY
    invoice_type,
    price_type
ORDER BY
    invoice_type,
    price_type;

-- Check missing values in the cleaned dataset
SELECT
    COUNT(*) FILTER (
        WHERE "InvoiceNo" IS NULL
    ) AS missing_invoice_no,
    COUNT(*) FILTER (
        WHERE "StockCode" IS NULL
    ) AS missing_stock_code,
    COUNT(*) FILTER (
        WHERE "Description" IS NULL
    ) AS missing_description,
    COUNT(*) FILTER (
        WHERE "Quantity" IS NULL
    ) AS missing_quantity,
    COUNT(*) FILTER (
        WHERE "InvoiceDate" IS NULL
    ) AS missing_invoice_date,
    COUNT(*) FILTER (
        WHERE "UnitPrice" IS NULL
    ) AS missing_unit_price,
    COUNT(*) FILTER (
        WHERE "CustomerID" IS NULL
    ) AS missing_customer_id,
    COUNT(*) FILTER (
        WHERE "Country" IS NULL
    ) AS missing_country
FROM online_retail_cleaned;

-- Check blank or whitespace-only text values
SELECT
    COUNT(*) FILTER (
        WHERE TRIM("StockCode") = ''
    ) AS blank_stock_codes,
    COUNT(*) FILTER (
        WHERE TRIM("Description") = ''
    ) AS blank_descriptions,
    COUNT(*) FILTER (
        WHERE TRIM("CustomerID") = ''
    ) AS blank_customer_ids,
    COUNT(*) FILTER (
        WHERE TRIM("Country") = ''
    ) AS blank_countries
FROM online_retail_cleaned;

-- Identify non-numeric stock codes and their record counts
SELECT
    "StockCode",
    COUNT(*) AS total_records,
    COUNT(DISTINCT "Description") AS unique_descriptions
FROM online_retail_cleaned
WHERE "StockCode" !~ '^[0-9]+$'
GROUP BY "StockCode"
ORDER BY total_records DESC
LIMIT 20;

-- Identify unusually high positive quantities in the cleaned dataset
SELECT
    "InvoiceNo",
    "StockCode",
    "Description",
    "Quantity",
    "UnitPrice",
    revenue,
    "CustomerID",
    "Country"
FROM online_retail_cleaned
WHERE "Quantity" >= 1000
ORDER BY "Quantity" DESC;

-- Profile negative quantities by invoice and price classification
SELECT
    invoice_type,
    price_type,
    COUNT(*) AS total_records,
    SUM("Quantity") AS total_quantity,
    COUNT(DISTINCT "InvoiceNo") AS unique_invoices,
    SUM(revenue) AS total_revenue
FROM online_retail_cleaned
WHERE "Quantity" < 0
GROUP BY
    invoice_type,
    price_type
ORDER BY
    invoice_type,
    price_type;

-- Summarize revenue by invoice and price classification
SELECT
    invoice_type,
    price_type,
    COUNT(*) AS total_records,
    SUM(revenue) AS total_revenue,
    SUM("Quantity") AS total_quantity
FROM online_retail_cleaned
GROUP BY
    invoice_type,
    price_type
ORDER BY
    invoice_type,
    price_type;

-- Calculate gross sales, cancellation value, and net sales revenue
SELECT 
	SUM(
        CASE
            WHEN invoice_type = 'regular'
             AND price_type = 'paid'
            THEN revenue
            ELSE 0
        END
    ) AS gross_sales,
    SUM(
        CASE
            WHEN invoice_type = 'cancellation'
             AND price_type = 'paid'
            THEN revenue
            ELSE 0
        END
    ) AS cancellation_value,
    SUM(
        CASE
            WHEN invoice_type IN ('regular', 'cancellation')
             AND price_type = 'paid'
            THEN revenue
            ELSE 0
        END
    ) AS net_sales_revenue
FROM online_retail_cleaned;