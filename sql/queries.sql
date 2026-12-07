
-- =====================================================
-- TRACK A: RETAIL AND E-COMMERCE PERFORMANCE
-- SQL ANALYSIS QUERIES
-- =====================================================

-- QUERY 1: Top 10 countries by total revenue
-- Purpose: Identify the countries generating the highest revenue.

SELECT
    Country,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM retail
GROUP BY Country
ORDER BY Total_Revenue DESC
LIMIT 10;

-- QUERY 2: Monthly revenue
-- Purpose: Examine revenue trends over time.

SELECT
    STRFTIME('%Y-%m', InvoiceDate) AS Sales_Month,
    ROUND(SUM(Revenue), 2) AS Monthly_Revenue
FROM retail
GROUP BY Sales_Month
ORDER BY Sales_Month;

-- QUERY 3: Top 10 physical products by revenue
-- Purpose: Identify the best-performing physical products.
-- DOT and POST are excluded because they represent postage charges.

SELECT
    StockCode,
    Description,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM retail
WHERE StockCode NOT IN ('DOT', 'POST')
GROUP BY StockCode, Description
ORDER BY Total_Revenue DESC
LIMIT 10;

-- QUERY 4: High-value customers
-- Purpose: Identify customers generating more than £10,000 in net revenue.

SELECT
    "Customer ID",
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    COUNT(DISTINCT Invoice) AS Invoice_Count
FROM retail
WHERE "Customer ID" IS NOT NULL
GROUP BY "Customer ID"
HAVING SUM(Revenue) > 10000
ORDER BY Total_Revenue DESC;

-- QUERY 5: Top three products by country using a window function
-- Purpose: Rank products within each country by revenue.
-- RANK() allows products with equal revenue to share a rank.

WITH ProductSales AS (
    SELECT
        Country,
        Description,
        ROUND(SUM(Revenue), 2) AS Total_Revenue
    FROM retail
    WHERE Description IS NOT NULL
    GROUP BY Country, Description
),
RankedProducts AS (
    SELECT
        Country,
        Description,
        Total_Revenue,
        RANK() OVER (
            PARTITION BY Country
            ORDER BY Total_Revenue DESC
        ) AS Product_Rank
    FROM ProductSales
)
SELECT *
FROM RankedProducts
WHERE Product_Rank <= 3
ORDER BY Country, Product_Rank;

-- QUERY 6: JOIN country summary with transaction data
-- Purpose: Combine transaction records with country-level sales summaries.

SELECT
    r.Country,
    c.Total_Invoices,
    c.Total_Revenue
FROM retail AS r
INNER JOIN country_summary AS c
    ON r.Country = c.Country
GROUP BY
    r.Country,
    c.Total_Invoices,
    c.Total_Revenue
ORDER BY c.Total_Revenue DESC
LIMIT 10;