-- Count unique identified customers from regular paid transactions
SELECT
    COUNT(DISTINCT "CustomerID") AS total_customers
FROM online_retail_cleaned
WHERE invoice_type = 'regular'
  AND price_type = 'paid'
  AND "CustomerID" IS NOT NULL;

-- Count identified customers and unique regular paid invoices
SELECT
    COUNT(DISTINCT "CustomerID") AS total_customers,
    COUNT(DISTINCT "InvoiceNo") AS total_invoices
FROM online_retail_cleaned
WHERE invoice_type = 'regular'
  AND price_type = 'paid'
  AND "CustomerID" IS NOT NULL;

-- Calculate the average number of invoices per identified customer
SELECT
    COUNT(DISTINCT "InvoiceNo")::NUMERIC
    / COUNT(DISTINCT "CustomerID") AS avg_invoice_per_customer
FROM online_retail_cleaned
WHERE invoice_type = 'regular'
  AND price_type = 'paid'
  AND "CustomerID" IS NOT NULL;

-- Calculate total revenue and average revenue per invoice
SELECT
    SUM("revenue") AS total_revenue,
    SUM("revenue") /
        COUNT(DISTINCT "InvoiceNo") AS avg_revenue_per_invoice
FROM online_retail_cleaned
WHERE invoice_type = 'regular'
  AND price_type = 'paid'
  AND "CustomerID" IS NOT NULL;

-- Calculate average revenue per identified customer
SELECT
    SUM("revenue") /
        COUNT(DISTINCT "CustomerID") AS avg_revenue_per_customer
FROM online_retail_cleaned
WHERE invoice_type = 'regular'
  AND price_type = 'paid'
  AND "CustomerID" IS NOT NULL;

-- Count unique invoices for each identified customer
SELECT
    "CustomerID",
    COUNT(DISTINCT "InvoiceNo") AS total_invoices
FROM online_retail_cleaned
WHERE invoice_type = 'regular'
  AND price_type = 'paid'
  AND "CustomerID" IS NOT NULL
GROUP BY "CustomerID";

-- Classify customers and calculate their percentage
WITH customer_orders AS (
    SELECT
        "CustomerID",
        COUNT(DISTINCT "InvoiceNo") AS total_invoices
    FROM online_retail_cleaned
    WHERE invoice_type = 'regular'
      AND price_type = 'paid'
      AND "CustomerID" IS NOT NULL
    GROUP BY "CustomerID"
)
SELECT
    CASE
        WHEN total_invoices = 1 THEN 'One-time customer'
        ELSE 'Repeat customer'
    END AS customer_type,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage
FROM customer_orders
GROUP BY customer_type
ORDER BY total_customers DESC;

-- Classify customers by purchase frequency and calculate percentages
WITH customer_orders AS (
    SELECT
        "CustomerID",
        COUNT(DISTINCT "InvoiceNo") AS total_invoices
    FROM online_retail_cleaned
    WHERE invoice_type = 'regular'
      AND price_type = 'paid'
      AND "CustomerID" IS NOT NULL
    GROUP BY "CustomerID"
)
SELECT
    CASE
        WHEN total_invoices = 1 THEN 'One-time customer'
        WHEN total_invoices <= 5 THEN 'Low-frequency repeat'
        WHEN total_invoices <= 10 THEN 'Medium-frequency repeat'
        ELSE 'High-frequency repeat'
    END AS customer_type,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage
FROM customer_orders
GROUP BY customer_type
ORDER BY total_customers DESC;

-- Calculate total spending, invoice count per customer and average spend per invoice
WITH customer_spending AS (
    SELECT
        "CustomerID",
        SUM("revenue") AS total_spending,
        COUNT(DISTINCT "InvoiceNo") AS total_invoices
    FROM online_retail_cleaned
    WHERE invoice_type = 'regular'
      AND price_type = 'paid'
      AND "CustomerID" IS NOT NULL
    GROUP BY "CustomerID"
)
SELECT
    "CustomerID",
	total_spending,total_invoices,
    total_spending/
    total_invoices AS avg_spend_per_invoice
FROM customer_spending
ORDER BY total_spending DESC;

-- Identify the top 10 customers by total spending
WITH customer_spending AS (
    SELECT
        "CustomerID",
        SUM("revenue") AS total_spending,
        COUNT(DISTINCT "InvoiceNo") AS total_invoices
    FROM online_retail_cleaned
    WHERE invoice_type = 'regular'
      AND price_type = 'paid'
      AND "CustomerID" IS NOT NULL
    GROUP BY "CustomerID"
)
SELECT
    "CustomerID",
    total_spending,
    total_invoices,
    ROUND(
        total_spending / total_invoices,
        2
    ) AS avg_spend_per_invoice
FROM customer_spending
ORDER BY total_spending DESC
LIMIT 10;

-- Calculate the median total spending across all identified customers
WITH customer_spending AS (
    SELECT
        "CustomerID",
        SUM("revenue") AS total_spending,
        COUNT(DISTINCT "InvoiceNo") AS total_invoices
    FROM online_retail_cleaned
    WHERE invoice_type = 'regular'
      AND price_type = 'paid'
      AND "CustomerID" IS NOT NULL
    GROUP BY "CustomerID"
)
SELECT
    PERCENTILE_CONT(0.5)
    WITHIN GROUP (ORDER BY total_spending) AS median_spending
FROM customer_spending;

-- Calculate the median number of invoices per customer
WITH customer_spending AS (
    SELECT
        "CustomerID",
        SUM("revenue") AS total_spending,
        COUNT(DISTINCT "InvoiceNo") AS total_invoices
    FROM online_retail_cleaned
    WHERE invoice_type = 'regular'
      AND price_type = 'paid'
      AND "CustomerID" IS NOT NULL
    GROUP BY "CustomerID"
)
SELECT
    PERCENTILE_CONT(0.5)
    WITHIN GROUP (ORDER BY total_invoices) AS median_invoices
FROM customer_spending;

-- Segment customers based on spending and purchase frequency
WITH customer_spending AS (
    SELECT
        "CustomerID",
        SUM("revenue") AS total_spending,
        COUNT(DISTINCT "InvoiceNo") AS total_invoices
    FROM online_retail_cleaned
    WHERE invoice_type = 'regular'
      AND price_type = 'paid'
      AND "CustomerID" IS NOT NULL
    GROUP BY "CustomerID"
),
customer_medians AS (
    SELECT
        PERCENTILE_CONT(0.5)
            WITHIN GROUP (ORDER BY total_spending) AS median_spending,
        PERCENTILE_CONT(0.5)
            WITHIN GROUP (ORDER BY total_invoices) AS median_invoices
    FROM customer_spending
),
customer_segments AS (
    SELECT
        cs."CustomerID",
        cs.total_spending,
        cs.total_invoices,
        CASE
            WHEN cs.total_spending > cm.median_spending
                 AND cs.total_invoices > cm.median_invoices
                THEN 'High-value frequent'
            WHEN cs.total_spending > cm.median_spending
                 AND cs.total_invoices <= cm.median_invoices
                THEN 'High-value occasional'
            WHEN cs.total_spending <= cm.median_spending
                 AND cs.total_invoices > cm.median_invoices
                THEN 'Low-value frequent'
            ELSE 'Low-value occasional'
        END AS customer_segment
    FROM customer_spending cs
    CROSS JOIN customer_medians cm
)
SELECT
    customer_segment,
    COUNT(*) AS total_customers,
	ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage
FROM customer_segments
GROUP BY customer_segment
ORDER BY total_customers DESC;
-- Median-based thresholds are used for relative customer segmentation.
-- High spending: above median spending.
-- Low spending: at or below median spending.
-- High frequency: above median invoice count.
-- Low frequency: at or below median invoice count.