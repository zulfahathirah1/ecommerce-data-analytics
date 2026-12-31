-- Identify the top 10 best-selling products by total quantity sold
SELECT
    "StockCode",
    "Description",
    SUM("Quantity") AS total_quantity
FROM online_retail_cleaned
WHERE invoice_type = 'regular'
  AND price_type = 'paid' AND "StockCode" NOT IN (
    'DOT', 'POST', 'M', 'C2',
    'AMAZONFEE', 'CRUK', 'BANK CHARGES', 'D', 'S'
)
GROUP BY
    "StockCode",
    "Description"
ORDER BY total_quantity DESC
LIMIT 10;

-- Identify the top 10 products by total sales revenue
SELECT
    "StockCode",
    "Description",
    SUM("Quantity") AS total_quantity,
    SUM("revenue") AS total_revenue
FROM online_retail_cleaned
WHERE invoice_type = 'regular'
  AND price_type = 'paid' AND "StockCode" NOT IN (
    'DOT', 'POST', 'M', 'C2',
    'AMAZONFEE', 'CRUK', 'BANK CHARGES', 'D', 'S'
)
GROUP BY
    "StockCode",
    "Description"
ORDER BY total_revenue DESC
LIMIT 10;

-- Compare product performance using quantity, revenue, and average selling price
SELECT
    "StockCode",
    "Description",
    SUM("Quantity") AS total_quantity,
    SUM("revenue") AS total_revenue,
    SUM("revenue") / NULLIF(SUM("Quantity"), 0) AS avg_selling_price
FROM online_retail_cleaned
WHERE invoice_type = 'regular'
  AND price_type = 'paid'
  AND "StockCode" NOT IN (
    'DOT', 'POST', 'M', 'C2',
    'AMAZONFEE', 'CRUK', 'BANK CHARGES', 'D', 'S'
)
GROUP BY
    "StockCode",
    "Description"
ORDER BY total_revenue DESC
LIMIT 10;

-- Analyse monthly product demand and revenue
SELECT
    "StockCode",
    "Description",
    DATE_TRUNC('month', "InvoiceDate") AS sales_month,
    SUM("Quantity") AS total_quantity,
    SUM("revenue") AS total_revenue
FROM online_retail_cleaned
WHERE invoice_type = 'regular'
  AND price_type = 'paid'
  AND "StockCode" NOT IN (
    'DOT', 'POST', 'M', 'C2',
    'AMAZONFEE', 'CRUK', 'BANK CHARGES', 'D', 'S'
)
GROUP BY
    "StockCode",
    "Description",
    DATE_TRUNC('month', "InvoiceDate")
ORDER BY
    sales_month ASC,
    total_quantity DESC;

-- Retrieve monthly product demand for December 2011
SELECT
    "StockCode",
    "Description",
    DATE_TRUNC('month', "InvoiceDate") AS sales_month,
    SUM("Quantity") AS total_quantity,
    SUM("revenue") AS total_revenue
FROM online_retail_cleaned
WHERE invoice_type = 'regular'
  AND price_type = 'paid'
  AND "StockCode" NOT IN (
    'DOT', 'POST', 'M', 'C2',
    'AMAZONFEE', 'CRUK', 'BANK CHARGES', 'D', 'S'
)
  AND "InvoiceDate" >= '2011-12-01'
  AND "InvoiceDate" < '2012-01-01'
GROUP BY
    "StockCode",
    "Description",
    DATE_TRUNC('month', "InvoiceDate")
ORDER BY total_quantity DESC
LIMIT 15;

-- Investigate invoice-level sales for Paper Craft Little Birdie
SELECT
    "InvoiceNo",
    "InvoiceDate",
    "CustomerID",
    "Country",
    "Quantity",
    "UnitPrice",
    "revenue"
FROM online_retail_cleaned
WHERE "StockCode" = '23843'
  AND invoice_type = 'regular'
  AND price_type = 'paid'
ORDER BY "Quantity" DESC;

-- Summarise invoice count and quantity distribution for Paper Craft Little Birdie
SELECT
    COUNT(DISTINCT "InvoiceNo") AS total_invoices,
    SUM("Quantity") AS total_quantity,
    MAX("Quantity") AS largest_invoice_quantity,
    MIN("Quantity") AS smallest_invoice_quantity,
    AVG("Quantity") AS average_quantity_per_invoice
FROM online_retail_cleaned
WHERE "StockCode" = '23843'
  AND invoice_type = 'regular'
  AND price_type = 'paid';

-- Identify high-volume products with low invoice counts
SELECT
    "StockCode",
    "Description",
    COUNT(DISTINCT "InvoiceNo") AS total_invoices,
    SUM("Quantity") AS total_quantity,
    SUM("revenue") AS total_revenue
FROM online_retail_cleaned
WHERE invoice_type = 'regular'
  AND price_type = 'paid'
  AND "StockCode" NOT IN (
    'DOT', 'POST', 'M', 'C2',
    'AMAZONFEE', 'CRUK', 'BANK CHARGES', 'D', 'S'
)
GROUP BY
    "StockCode",
    "Description"
HAVING SUM("Quantity") >= 10000
ORDER BY
    total_invoices ASC,
    total_quantity DESC
LIMIT 15;

-- Analyse monthly demand trends for selected high-volume products
SELECT
    "StockCode",
    "Description",
    DATE_TRUNC('month', "InvoiceDate") AS sales_month,
    COUNT(DISTINCT "InvoiceNo") AS total_invoices,
    SUM("Quantity") AS total_quantity,
    SUM("revenue") AS total_revenue
FROM online_retail_cleaned
WHERE invoice_type = 'regular'
  AND price_type = 'paid'
  AND "StockCode" IN ('23166', '16014', '84212')
GROUP BY
    "StockCode",
    "Description",
    DATE_TRUNC('month', "InvoiceDate")
ORDER BY
    "StockCode",
    sales_month;

-- Investigate invoice-level sales for Medium Ceramic Top Storage Jar
SELECT
    "InvoiceNo",
    "InvoiceDate",
    "CustomerID",
    "Country",
    "Quantity",
    "UnitPrice",
    "revenue"
FROM online_retail_cleaned
WHERE "StockCode" = '23166'
  AND invoice_type = 'regular'
  AND price_type = 'paid'
ORDER BY "Quantity" DESC
LIMIT 10;

-- Calculate month-over-month product demand growth (explore query)
WITH monthly_sales AS (
    SELECT
        "StockCode",
        "Description",
        DATE_TRUNC('month', "InvoiceDate") AS sales_month,
        SUM("Quantity") AS total_quantity
    FROM online_retail_cleaned
    WHERE invoice_type = 'regular'
      AND price_type = 'paid'
      AND "StockCode" IN ('84212', '16014', '23166')
    GROUP BY
        "StockCode",
        "Description",
        DATE_TRUNC('month', "InvoiceDate")
),
previous_sales AS (
    SELECT
        "StockCode",
        "Description",
        sales_month,
        total_quantity,
        LAG(total_quantity) OVER (
            PARTITION BY "StockCode"
            ORDER BY sales_month
        ) AS previous_month_quantity
    FROM monthly_sales
)
SELECT
    "StockCode",
    "Description",
    sales_month,
    total_quantity,
    previous_month_quantity,
    ROUND(
        (
            (total_quantity - previous_month_quantity)::NUMERIC
            / NULLIF(previous_month_quantity, 0)
        ) * 100,
        2
    ) AS mom_growth_percentage
FROM previous_sales
ORDER BY sales_month;

-- Generate a complete monthly demand series for selected products
WITH product_list AS (
    SELECT DISTINCT
        "StockCode",
        "Description"
    FROM online_retail_cleaned
    WHERE "StockCode" IN ('84212', '16014', '23166')
),
month_series AS (
    SELECT
        generate_series(
            '2010-12-01'::DATE,
            '2011-12-01'::DATE,
            INTERVAL '1 month'
        ) AS sales_month
),
monthly_sales AS (
    SELECT
        "StockCode",
        DATE_TRUNC('month', "InvoiceDate") AS sales_month,
        SUM("Quantity") AS total_quantity
    FROM online_retail_cleaned
    WHERE invoice_type = 'regular'
      AND price_type = 'paid'
      AND "StockCode" IN ('84212', '16014', '23166')
    GROUP BY
        "StockCode",
        DATE_TRUNC('month', "InvoiceDate")
),
complete_months AS (
    SELECT
        p."StockCode",
        p."Description",
        m.sales_month,
        COALESCE(s.total_quantity, 0) AS total_quantity
    FROM product_list p
    CROSS JOIN month_series m
    LEFT JOIN monthly_sales s
        ON p."StockCode" = s."StockCode"
       AND m.sales_month = s.sales_month
),
previous_sales AS (
    SELECT
        *,
        LAG(total_quantity) OVER (
            PARTITION BY "StockCode"
            ORDER BY sales_month
        ) AS previous_month_quantity
    FROM complete_months
)
SELECT
    "StockCode",
    "Description",
    sales_month,
    total_quantity,
    previous_month_quantity,
    ROUND(
        (
            (total_quantity - previous_month_quantity)::NUMERIC
            / NULLIF(previous_month_quantity, 0)
        ) * 100,
        2
    ) AS mom_growth_percentage
FROM previous_sales
ORDER BY
    "StockCode",
    sales_month;

-- Identify the top 10 products by cancelled quantity
SELECT
    "StockCode",
    "Description",
    SUM("Quantity") AS total_quantity
FROM online_retail_cleaned
WHERE invoice_type = 'cancellation'
  AND price_type = 'paid' 
AND "StockCode" NOT IN (
    'DOT', 'POST', 'M', 'C2',
    'AMAZONFEE', 'CRUK', 'BANK CHARGES', 'D', 'S'
)
GROUP BY
    "StockCode",
    "Description"
ORDER BY total_quantity ASC
LIMIT 10;

-- Identify the 10 lowest-selling products by quantity
SELECT
    "StockCode",
    "Description",
    SUM("Quantity") AS total_quantity
FROM online_retail_cleaned
WHERE invoice_type = 'regular'
  AND price_type = 'paid' 
AND "StockCode" NOT IN (
    'DOT', 'POST', 'M', 'C2',
    'AMAZONFEE', 'CRUK', 'BANK CHARGES', 'D', 'S'
)
GROUP BY
    "StockCode",
    "Description"
ORDER BY total_quantity ASC
LIMIT 10;

-- Calculate product cancellation rates by stock code
WITH regular_sales AS (
    SELECT
        "StockCode",
        SUM("Quantity") AS regular_quantity
    FROM online_retail_cleaned
    WHERE invoice_type = 'regular'
      AND price_type = 'paid'
      AND "StockCode" NOT IN (
          'DOT', 'POST', 'M', 'C2',
          'AMAZONFEE', 'CRUK', 'BANK CHARGES', 'D', 'S'
      )
    GROUP BY "StockCode"
),
cancelled_sales AS (
    SELECT
        "StockCode",
        ABS(SUM("Quantity")) AS cancelled_quantity
    FROM online_retail_cleaned
    WHERE invoice_type = 'cancellation'
      AND price_type = 'paid'
      AND "StockCode" NOT IN (
          'DOT', 'POST', 'M', 'C2',
          'AMAZONFEE', 'CRUK', 'BANK CHARGES', 'D', 'S'
      )
    GROUP BY "StockCode"
)
SELECT
    r."StockCode",
    r.regular_quantity,
    COALESCE(c.cancelled_quantity, 0) AS cancelled_quantity,
    ROUND(
        (
            COALESCE(c.cancelled_quantity, 0)::NUMERIC
            / NULLIF(r.regular_quantity, 0)
        ) * 100,
        2
    ) AS cancellation_rate
FROM regular_sales r
LEFT JOIN cancelled_sales c
    ON r."StockCode" = c."StockCode"
WHERE r.regular_quantity >= 100
ORDER BY cancellation_rate DESC;

-- Identify products with the highest cancellation quantity and revenue
SELECT
    "StockCode",
    "Description",
    SUM("Quantity") AS cancelled_quantity,
    SUM("revenue") AS cancelled_revenue
FROM online_retail_cleaned
WHERE invoice_type = 'cancellation'
  AND price_type = 'paid'
  AND "StockCode" NOT IN (
    'DOT', 'POST', 'M', 'C2',
    'AMAZONFEE', 'CRUK', 'BANK CHARGES', 'D', 'S'
)
GROUP BY
    "StockCode",
    "Description"
ORDER BY cancelled_revenue ASC
LIMIT 10;

-- Rank the top-selling products within each country
WITH product_sales AS (
    SELECT
        "Country",
        "StockCode",
        "Description",
        SUM("Quantity") AS total_quantity,
        SUM("revenue") AS total_revenue
    FROM online_retail_cleaned
    WHERE invoice_type = 'regular'
      AND price_type = 'paid'
      AND "StockCode" NOT IN (
    'DOT', 'POST', 'M', 'C2',
    'AMAZONFEE', 'CRUK', 'BANK CHARGES', 'D', 'S'
)
    GROUP BY
        "Country",
        "StockCode",
        "Description"
),
product_ranking AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY "Country"
            ORDER BY total_quantity DESC
        ) AS product_rank
    FROM product_sales
)
SELECT
    "Country",
    "StockCode",
    "Description",
    total_quantity,
    total_revenue,
    product_rank
FROM product_ranking
WHERE product_rank <= 5
ORDER BY
    "Country",
    product_rank;

-- Rank the top rrevenue products within each country
WITH product_sales AS (
    SELECT
        "Country",
        "StockCode",
        "Description",
        SUM("Quantity") AS total_quantity,
        SUM("revenue") AS total_revenue
    FROM online_retail_cleaned
    WHERE invoice_type = 'regular'
      AND price_type = 'paid'
      AND "StockCode" NOT IN (
    'DOT', 'POST', 'M', 'C2',
    'AMAZONFEE', 'CRUK', 'BANK CHARGES', 'D', 'S'
)
    GROUP BY
        "Country",
        "StockCode",
        "Description"
),
product_ranking AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY "Country"
            ORDER BY total_revenue DESC
        ) AS product_rank
    FROM product_sales
)
SELECT
    "Country",
    "StockCode",
    "Description",
    total_quantity,
    total_revenue,
    product_rank
FROM product_ranking
WHERE product_rank <= 5 
ORDER BY
    "Country",
    product_rank;