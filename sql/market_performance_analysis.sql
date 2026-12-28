-- Calculate net sales revenue, invoice count, and customer count by country
SELECT
    "Country",
    SUM(
        CASE
            WHEN invoice_type IN ('regular', 'cancellation')
                 AND price_type = 'paid'
            THEN revenue
            ELSE 0
        END
    ) AS net_sales_revenue,
    COUNT(DISTINCT "InvoiceNo") AS total_invoices,
    COUNT(DISTINCT "CustomerID") AS total_customers
FROM online_retail_cleaned
GROUP BY "Country"
ORDER BY net_sales_revenue DESC;

-- Calculate each country's percentage contribution to total net sales revenue
SELECT
    "Country",
    SUM(
        CASE
            WHEN invoice_type IN ('regular', 'cancellation')
                 AND price_type = 'paid'
            THEN revenue
            ELSE 0
        END
    )
    /
    NULLIF(
        SUM(SUM(
            CASE
                WHEN invoice_type IN ('regular', 'cancellation')
                     AND price_type = 'paid'
                THEN revenue
                ELSE 0
            END
        )) OVER (),
        0
    ) * 100 AS revenue_contribution_percentage
FROM online_retail_cleaned
GROUP BY "Country"
ORDER BY revenue_contribution_percentage DESC;

-- Select country and calculate customer, invoice, and net revenue metrics
SELECT
    "Country",
    COUNT(DISTINCT "CustomerID") AS total_unique_customers,
    COUNT(DISTINCT "InvoiceNo") AS total_invoices,
    SUM(
        CASE
            WHEN invoice_type IN ('regular', 'cancellation')
                 AND price_type = 'paid'
            THEN revenue
            ELSE 0
        END
    ) AS net_sales_revenue
FROM online_retail_cleaned
GROUP BY "Country"
ORDER BY total_unique_customers DESC;

-- Calculate average net sales revenue per identified customer
SELECT "Country", SUM(
    CASE
        WHEN invoice_type IN ('regular', 'cancellation')
             AND price_type = 'paid'
        THEN revenue
        ELSE 0
    END
)
/
NULLIF(COUNT(DISTINCT "CustomerID"), 0)
AS avg_revenue_per_customer
FROM online_retail_cleaned  
GROUP BY "Country" 
ORDER BY avg_revenue_per_customer DESC;

-- Calculate average net sales revenue per invoice
SELECT "Country", SUM(
    CASE
        WHEN invoice_type IN ('regular', 'cancellation')
             AND price_type = 'paid'
        THEN revenue
        ELSE 0
    END
)
/
NULLIF(COUNT(DISTINCT "InvoiceNo"), 0)
AS avg_revenue_per_invoice
FROM online_retail_cleaned  
GROUP BY "Country" 
ORDER BY avg_revenue_per_invoice DESC;

-- Calculate monthly net sales revenue
SELECT
    DATE_TRUNC('month', "InvoiceDate") AS sales_month,
	SUM(
        CASE
            WHEN invoice_type IN ('regular', 'cancellation')
                 AND price_type = 'paid'
            THEN revenue
            ELSE 0
        END
    ) AS monthly_net_revenue
FROM online_retail_cleaned
GROUP BY DATE_TRUNC('month', "InvoiceDate")
ORDER BY sales_month ASC;

-- Compare monthly net sales revenue across countries
SELECT "Country",
    DATE_TRUNC('month', "InvoiceDate") AS sales_month,
    SUM(
        CASE
            WHEN invoice_type IN ('regular', 'cancellation')
                 AND price_type = 'paid'
            THEN revenue
            ELSE 0
        END
    ) AS monthly_net_revenue
FROM online_retail_cleaned
GROUP BY
    DATE_TRUNC('month', "InvoiceDate"),
    "Country"
ORDER BY
    sales_month ASC,
    monthly_net_revenue DESC;

-- Compare monthly revenue trends across the top five international markets
SELECT
    "Country",
    DATE_TRUNC('month', "InvoiceDate") AS sales_month,
    SUM(
        CASE
            WHEN invoice_type IN ('regular', 'cancellation')
                 AND price_type = 'paid'
            THEN revenue
            ELSE 0
        END
    ) AS monthly_net_revenue
FROM online_retail_cleaned
WHERE "Country" IN (
    'Germany',
    'Netherlands',
    'EIRE',
    'France',
    'Australia'
)
GROUP BY
    "Country",
    DATE_TRUNC('month', "InvoiceDate")
ORDER BY
    sales_month ASC,
    monthly_net_revenue DESC;

-- Compare gross sales, cancellation value, and net sales by country and month
SELECT "Country",DATE_TRUNC('month', "InvoiceDate") AS sales_month, SUM(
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
)AS cancellation_value,
SUM(
    CASE
        WHEN invoice_type IN ('regular', 'cancellation')
             AND price_type = 'paid'
        THEN revenue
        ELSE 0
    END
) AS net_sales_revenue
FROM online_retail_cleaned
WHERE "Country" IN (
    'Germany',
    'Netherlands',
    'EIRE',
    'France',
    'Australia'
)
GROUP BY
    "Country",
    DATE_TRUNC('month', "InvoiceDate")
ORDER BY
    sales_month ASC,
    "Country" ASC;

-- Compare monthly invoice volume,gross sales by country and average gross revenue per invoice
SELECT
    "Country",
    DATE_TRUNC('month', "InvoiceDate") AS sales_month,
    COUNT(DISTINCT CASE
        WHEN invoice_type = 'regular'
             AND price_type = 'paid'
        THEN "InvoiceNo"
    END) AS total_invoices,
    SUM(CASE
        WHEN invoice_type = 'regular'
             AND price_type = 'paid'
        THEN revenue
        ELSE 0
    END) AS gross_sales, 
SUM(
    CASE
        WHEN invoice_type = 'regular'
             AND price_type = 'paid'
        THEN revenue
        ELSE 0
    END
)
/
NULLIF(
    COUNT(DISTINCT CASE
        WHEN invoice_type = 'regular'
             AND price_type = 'paid'
        THEN "InvoiceNo"
    END),
    0
) AS avg_gross_revenue_per_invoice
FROM online_retail_cleaned
WHERE "Country" IN (
    'Germany',
    'Netherlands',
    'EIRE',
    'France',
    'Australia'
)
GROUP BY
    "Country",
    DATE_TRUNC('month', "InvoiceDate")
ORDER BY
    sales_month ASC,
    gross_sales DESC;

-- Compare customer count and revenue performance by country
SELECT
    "Country",
    COUNT(DISTINCT "CustomerID") AS total_customers,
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
            WHEN invoice_type IN ('regular', 'cancellation')
                 AND price_type = 'paid'
            THEN revenue
            ELSE 0
        END
    ) AS net_sales_revenue,
    SUM(
        CASE
            WHEN invoice_type IN ('regular', 'cancellation')
                 AND price_type = 'paid'
            THEN revenue
            ELSE 0
        END
    )
    /
    NULLIF(COUNT(DISTINCT "CustomerID"), 0)
    AS avg_revenue_per_customer
FROM online_retail_cleaned
GROUP BY "Country"
ORDER BY net_sales_revenue DESC;