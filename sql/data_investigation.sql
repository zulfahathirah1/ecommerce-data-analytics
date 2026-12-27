-- Count total records and distinct business entities in the raw dataset
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT "InvoiceNo") AS unique_invoices,
    COUNT(DISTINCT "StockCode") AS unique_products,
    COUNT(DISTINCT "CustomerID") AS unique_customers
FROM stg_online_retail;

-- Count missing values in each column of the raw dataset
SELECT
    COUNT(*) FILTER (WHERE "InvoiceNo" IS NULL) AS missing_invoice_no,
    COUNT(*) FILTER (WHERE "StockCode" IS NULL) AS missing_stock_code,
    COUNT(*) FILTER (WHERE "Description" IS NULL) AS missing_description,
    COUNT(*) FILTER (WHERE "Quantity" IS NULL) AS missing_quantity,
    COUNT(*) FILTER (WHERE "InvoiceDate" IS NULL) AS missing_invoice_date,
    COUNT(*) FILTER (WHERE "UnitPrice" IS NULL) AS missing_unit_price,
    COUNT(*) FILTER (WHERE "CustomerID" IS NULL) AS missing_customer_id,
    COUNT(*) FILTER (WHERE "Country" IS NULL) AS missing_country
FROM stg_online_retail;

-- Identify exact duplicate transaction rows in the raw dataset
SELECT
    COUNT(*) AS duplicate_groups,
    SUM(record_count - 1) AS extra_duplicate_rows
FROM (
    SELECT
        "InvoiceNo",
        "StockCode",
        "Description",
        "Quantity",
        "InvoiceDate",
        "UnitPrice",
        "CustomerID",
        "Country",
        COUNT(*) AS record_count
    FROM stg_online_retail
    GROUP BY
        "InvoiceNo",
        "StockCode",
        "Description",
        "Quantity",
        "InvoiceDate",
        "UnitPrice",
        "CustomerID",
        "Country"
    HAVING COUNT(*) > 1
) AS duplicates;

-- Calculate the expected row count after removing exact duplicates
SELECT
    COUNT(*) AS raw_rows,
    COUNT(DISTINCT (
        "InvoiceNo",
        "StockCode",
        "Description",
        "Quantity",
        "InvoiceDate",
        "UnitPrice",
        "CustomerID",
        "Country"
    )) AS distinct_rows,
    COUNT(*) - COUNT(DISTINCT (
        "InvoiceNo",
        "StockCode",
        "Description",
        "Quantity",
        "InvoiceDate",
        "UnitPrice",
        "CustomerID",
        "Country"
    )) AS duplicate_rows
FROM stg_online_retail;

-- Count positive, negative, and zero quantity records
SELECT
    COUNT(*) FILTER (WHERE "Quantity" > 0) AS positive_quantity_rows,
    COUNT(*) FILTER (WHERE "Quantity" < 0) AS negative_quantity_rows,
    COUNT(*) FILTER (WHERE "Quantity" = 0) AS zero_quantity_rows
FROM stg_online_retail;

-- Compare negative quantity records by invoice number prefix
SELECT
    CASE
        WHEN "InvoiceNo" LIKE 'C%' THEN 'Cancellation prefix'
        ELSE 'No cancellation prefix'
    END AS invoice_type,
    COUNT(*) AS total_records,
    SUM("Quantity") AS total_quantity
FROM stg_online_retail
WHERE "Quantity" < 0
GROUP BY
    CASE
        WHEN "InvoiceNo" LIKE 'C%' THEN 'Cancellation prefix'
        ELSE 'No cancellation prefix'
    END
ORDER BY total_records DESC;

-- Inspect negative quantity records without a cancellation prefix
SELECT
    "InvoiceNo",
    "StockCode",
    "Description",
    "Quantity",
    "InvoiceDate",
    "UnitPrice",
    "CustomerID",
    "Country"
FROM stg_online_retail
WHERE "Quantity" < 0
  AND "InvoiceNo" NOT LIKE 'C%'
ORDER BY "InvoiceDate"
LIMIT 20;

-- Profile negative quantity records without a cancellation prefix
SELECT
    COUNT(*) AS total_records,
    COUNT(*) FILTER (
        WHERE "Description" IS NULL
    ) AS missing_description,
    COUNT(*) FILTER (
        WHERE "UnitPrice" = 0
    ) AS zero_unit_price,
    COUNT(*) FILTER (
        WHERE "CustomerID" IS NULL
    ) AS missing_customer_id,
    COUNT(*) FILTER (
        WHERE "Country" = 'United Kingdom'
    ) AS united_kingdom_records
FROM stg_online_retail
WHERE "Quantity" < 0
  AND "InvoiceNo" NOT LIKE 'C%';

-- Identify description patterns in negative quantity records without a cancellation prefix
SELECT
    COALESCE(NULLIF(TRIM("Description"), ''), '[Missing Description]') AS description,
    COUNT(*) AS total_records,
    SUM("Quantity") AS total_quantity
FROM stg_online_retail
WHERE "Quantity" < 0
  AND "InvoiceNo" NOT LIKE 'C%'
GROUP BY
    COALESCE(NULLIF(TRIM("Description"), ''), '[Missing Description]')
ORDER BY total_records DESC
LIMIT 20;

-- Categorize negative quantity records without a cancellation prefix
SELECT
    CASE
        WHEN "Description" IS NULL OR TRIM("Description") = ''
            THEN 'Missing description'
        WHEN LOWER("Description") LIKE '%damage%'
          OR LOWER("Description") LIKE '%destroy%'
          OR LOWER("Description") LIKE '%thrown away%'
          OR LOWER("Description") LIKE '%smashed%'
          OR LOWER("Description") LIKE '%crushed%'
          OR LOWER("Description") LIKE '%wet%'
            THEN 'Damaged or disposed stock'
        WHEN LOWER("Description") LIKE '%check%'
            THEN 'Stock checking'
        WHEN LOWER("Description") LIKE '%dotcom%'
          OR LOWER("Description") LIKE '%ebay%'
            THEN 'Online sales adjustment'
        WHEN TRIM("Description") IN ('?', '??')
            THEN 'Unclear description'
        ELSE 'Other'
    END AS adjustment_category,
    COUNT(*) AS total_records,
    SUM("Quantity") AS total_quantity
FROM stg_online_retail
WHERE "Quantity" < 0
  AND "InvoiceNo" NOT LIKE 'C%'
GROUP BY adjustment_category
ORDER BY total_records DESC;

-- Inspect descriptions classified as other operational adjustments
SELECT
    "Description",
    COUNT(*) AS total_records,
    SUM("Quantity") AS total_quantity,
    SUM("UnitPrice") AS total_unit_price
FROM stg_online_retail
WHERE "Quantity" < 0
  AND "InvoiceNo" NOT LIKE 'C%'
  AND (
      "Description" IS NOT NULL
      AND TRIM("Description") <> ''
      AND LOWER("Description") NOT LIKE '%damage%'
      AND LOWER("Description") NOT LIKE '%destroy%'
      AND LOWER("Description") NOT LIKE '%thrown away%'
      AND LOWER("Description") NOT LIKE '%smashed%'
      AND LOWER("Description") NOT LIKE '%crushed%'
      AND LOWER("Description") NOT LIKE '%wet%'
      AND LOWER("Description") NOT LIKE '%check%'
      AND LOWER("Description") NOT LIKE '%dotcom%'
      AND LOWER("Description") NOT LIKE '%ebay%'
      AND TRIM("Description") NOT IN ('?', '??')
  )
GROUP BY "Description"
ORDER BY total_records DESC;

-- Count records with positive, negative, and zero unit prices
SELECT
    COUNT(*) FILTER (WHERE "UnitPrice" > 0) AS positive_unit_price_rows,
    COUNT(*) FILTER (WHERE "UnitPrice" < 0) AS negative_unit_price_rows,
    COUNT(*) FILTER (WHERE "UnitPrice" = 0) AS zero_unit_price_rows
FROM stg_online_retail;

-- Inspect records with negative unit prices
SELECT
    "InvoiceNo",
    "StockCode",
    "Description",
    "Quantity",
    "InvoiceDate",
    "UnitPrice",
    "CustomerID",
    "Country"
FROM stg_online_retail
WHERE "UnitPrice" < 0;

-- Profile zero unit price records by quantity and description availability
SELECT
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE "Quantity" > 0) AS positive_quantity_rows,
    COUNT(*) FILTER (WHERE "Quantity" < 0) AS negative_quantity_rows,
    COUNT(*) FILTER (WHERE "Description" IS NULL) AS missing_description,
    COUNT(*) FILTER (WHERE "CustomerID" IS NULL) AS missing_customer_id
FROM stg_online_retail
WHERE "UnitPrice" = 0;

-- Investigate descriptions of positive quantity records with zero unit price
SELECT
    COALESCE(NULLIF(TRIM("Description"), ''), '[Missing Description]') AS description,
    COUNT(*) AS total_records,
    SUM("Quantity") AS total_quantity
FROM stg_online_retail
WHERE "UnitPrice" = 0
  AND "Quantity" > 0
GROUP BY
    COALESCE(NULLIF(TRIM("Description"), ''), '[Missing Description]')
ORDER BY total_records DESC
LIMIT 20;

-- Inspect positive quantity and zero unit price records with identified customers
SELECT
    "StockCode",
    "Description",
    COUNT(*) AS total_records,
    SUM("Quantity") AS total_quantity,
    COUNT(DISTINCT "CustomerID") AS unique_customers
FROM stg_online_retail
WHERE "UnitPrice" = 0
  AND "Quantity" > 0
  AND "CustomerID" IS NOT NULL
GROUP BY
    "StockCode",
    "Description"
ORDER BY total_records DESC
LIMIT 20;

-- Check whether zero-price items share invoices with paid items
SELECT
    COUNT(*) AS zero_price_records,
    COUNT(*) FILTER (
        WHERE EXISTS (
            SELECT 1
            FROM stg_online_retail AS paid
            WHERE paid."InvoiceNo" = zero_price."InvoiceNo"
              AND paid."UnitPrice" > 0
        )
    ) AS records_with_paid_items_in_same_invoice,
    COUNT(*) FILTER (
        WHERE NOT EXISTS (
            SELECT 1
            FROM stg_online_retail AS paid
            WHERE paid."InvoiceNo" = zero_price."InvoiceNo"
              AND paid."UnitPrice" > 0
        )
    ) AS records_without_paid_items_in_same_invoice
FROM stg_online_retail AS zero_price
WHERE zero_price."UnitPrice" = 0
  AND zero_price."Quantity" > 0
  AND zero_price."CustomerID" IS NOT NULL;

-- Inspect zero-price records without paid items in the same invoice
SELECT
    "InvoiceNo",
    "StockCode",
    "Description",
    "Quantity",
    "CustomerID",
    "Country"
FROM stg_online_retail AS zero_price
WHERE "UnitPrice" = 0
  AND "Quantity" > 0
  AND "CustomerID" IS NOT NULL
  AND NOT EXISTS (
      SELECT 1
      FROM stg_online_retail AS paid
      WHERE paid."InvoiceNo" = zero_price."InvoiceNo"
        AND paid."UnitPrice" > 0
  )
ORDER BY "InvoiceNo";

-- Inspect all transaction lines for selected zero-price invoices
SELECT
    "InvoiceNo",
    "InvoiceDate",
    "StockCode",
    "Description",
    "Quantity",
    "UnitPrice",
    "CustomerID",
    "Country"
FROM stg_online_retail
WHERE "InvoiceNo" IN ('543599', '564651', '568384', '578841')
ORDER BY
    "InvoiceNo",
    "UnitPrice" DESC;

-- Inspect unusually high quantities with zero unit price
SELECT
    "InvoiceNo",
    "StockCode",
    "Description",
    "Quantity",
    "InvoiceDate",
    "CustomerID",
    "Country"
FROM stg_online_retail
WHERE "UnitPrice" = 0
  AND "Quantity" >= 1000
ORDER BY "Quantity" DESC;

-- Summarize zero-price records by invoice prefix
SELECT
    CASE
        WHEN "InvoiceNo" LIKE 'C%' THEN 'Cancellation'
        ELSE 'Regular invoice prefix'
    END AS invoice_type,
    COUNT(*) AS total_records,
    SUM("Quantity") AS total_quantity,
    COUNT(DISTINCT "InvoiceNo") AS unique_invoices,
    COUNT(*) FILTER (
        WHERE "CustomerID" IS NOT NULL
    ) AS records_with_customer_id,
    COUNT(*) FILTER (
        WHERE "Description" IS NULL
    ) AS missing_description
FROM stg_online_retail
WHERE "UnitPrice" = 0
GROUP BY
    CASE
        WHEN "InvoiceNo" LIKE 'C%' THEN 'Cancellation'
        ELSE 'Regular invoice prefix'
    END
ORDER BY total_records DESC;

-- Profile zero-price records by quantity sign
SELECT
    CASE
        WHEN "Quantity" > 0 THEN 'Positive quantity'
        WHEN "Quantity" < 0 THEN 'Negative quantity'
        ELSE 'Zero quantity'
    END AS quantity_type,
    COUNT(*) AS total_records,
    SUM("Quantity") AS total_quantity,
    COUNT(DISTINCT "InvoiceNo") AS unique_invoices,
    COUNT(*) FILTER (
        WHERE "CustomerID" IS NOT NULL
    ) AS records_with_customer_id,
    COUNT(*) FILTER (
        WHERE "Description" IS NULL
    ) AS missing_description
FROM stg_online_retail
WHERE "UnitPrice" = 0
GROUP BY
    CASE
        WHEN "Quantity" > 0 THEN 'Positive quantity'
        WHEN "Quantity" < 0 THEN 'Negative quantity'
        ELSE 'Zero quantity'
    END
ORDER BY quantity_type;

-- Profile records with negative unit prices
SELECT
    "InvoiceNo",
    "StockCode",
    "Description",
    "Quantity",
    "UnitPrice",
    "CustomerID",
    "Country"
FROM stg_online_retail
WHERE "UnitPrice" < 0
ORDER BY "UnitPrice";

-- Profile invoice number patterns
SELECT
    CASE
        WHEN "InvoiceNo" LIKE 'C%' THEN 'Cancellation (C)'
        WHEN "InvoiceNo" LIKE 'A%' THEN 'Adjustment (A)'
        ELSE 'Regular invoice'
    END AS invoice_type,
    COUNT(*) AS total_records,
    COUNT(DISTINCT "InvoiceNo") AS unique_invoices
FROM stg_online_retail
GROUP BY
    CASE
        WHEN "InvoiceNo" LIKE 'C%' THEN 'Cancellation (C)'
        WHEN "InvoiceNo" LIKE 'A%' THEN 'Adjustment (A)'
        ELSE 'Regular invoice'
    END
ORDER BY total_records DESC;

-- Inspect all adjustment invoice records
SELECT
    "InvoiceNo",
    "StockCode",
    "Description",
    "Quantity",
    "InvoiceDate",
    "UnitPrice",
    "CustomerID",
    "Country"
FROM stg_online_retail
WHERE "InvoiceNo" LIKE 'A%'
ORDER BY "InvoiceNo";

-- Check the date range and identify records outside the expected period
SELECT
    MIN("InvoiceDate") AS earliest_invoice_date,
    MAX("InvoiceDate") AS latest_invoice_date,
    COUNT(*) FILTER (
        WHERE "InvoiceDate" < TIMESTAMP '2010-12-01'
           OR "InvoiceDate" >= TIMESTAMP '2012-01-01'
    ) AS records_outside_expected_period
FROM stg_online_retail;