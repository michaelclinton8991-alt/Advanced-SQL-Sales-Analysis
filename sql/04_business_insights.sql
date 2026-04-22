-- Inspect column structure, data types, and metadata
-- to understand the underlying dataset before analysis.

EXEC sp_help 'clean_sales';

-- Identify which regions contribute the most to total revenue
-- to support regional performance and market focus decisions.

SELECT
    Region,
    SUM(Sales) AS total_sales,
    RANK() OVER (ORDER BY SUM(Sales) DESC) AS sales_rank
FROM clean_sales
GROUP BY Region;

-- Identify high-value customers based on total revenue contribution
-- to support retention strategies and customer dependency analysis.

SELECT TOP 10
       Customer_Name,
       SUM(Sales) AS total_revenue
FROM clean_sales
GROUP BY Customer_Name
ORDER BY total_revenue DESC;

-- Identify sub-categories showing month-over-month sales decline
-- to highlight potential demand drop or product performance issues.

WITH monthly_product_sales AS (
    SELECT
        Sub_Category,
        DATEFROMPARTS(
            YEAR(Order_Date),
            MONTH(Order_Date),
            1
        ) AS sales_month,
        SUM(Sales) AS monthly_sales
    FROM clean_sales
    GROUP BY
        Sub_Category,
        DATEFROMPARTS(
            YEAR(Order_Date),
            MONTH(Order_Date),
            1
        )
),
sales_comparison AS (
    SELECT
        Sub_Category,
        sales_month,
        monthly_sales,
        LAG(monthly_sales) OVER (
            PARTITION BY Sub_Category
            ORDER BY sales_month
        ) AS prev_month_sales
    FROM monthly_product_sales
)
SELECT
    Sub_Category,
    sales_month,
    monthly_sales,
    prev_month_sales,
    monthly_sales - prev_month_sales AS sales_change
FROM sales_comparison
WHERE prev_month_sales IS NOT NULL
  AND monthly_sales < prev_month_sales
ORDER BY sales_change;

-- Evaluate profitability across product categories
-- to identify high-margin and low-margin business areas.

SELECT
    Category,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    SUM(Profit) * 100.0 / SUM(Sales) AS profit_margin
FROM clean_sales
GROUP BY Category
ORDER BY profit_margin DESC;

-- Track overall month-over-month sales growth
-- to understand business momentum and seasonality.

WITH monthly_sales AS (
    SELECT
        DATEFROMPARTS(YEAR(Order_Date), MONTH(Order_Date), 1) AS sales_month,
        SUM(Sales) AS monthly_sales
    FROM clean_sales
    GROUP BY DATEFROMPARTS(YEAR(Order_Date), MONTH(Order_Date), 1)
)
SELECT
    sales_month,
    monthly_sales,
    monthly_sales - LAG(monthly_sales) OVER (ORDER BY sales_month) AS mom_growth
FROM monthly_sales;

-- Measure revenue concentration by calculating the percentage of total revenue
-- contributed by the top 10 customers to assess business dependency risk.

WITH customer_revenue AS (
    SELECT
        Customer_Name,
        SUM(Sales) AS total_revenue
    FROM clean_sales
    GROUP BY Customer_Name
)
SELECT
    SUM(CASE WHEN revenue_rank <= 10 THEN total_revenue END) * 100.0 /
    SUM(total_revenue) AS top_10_revenue_pct
FROM (
    SELECT
        Customer_Name,
        total_revenue,
        RANK() OVER (ORDER BY total_revenue DESC) AS revenue_rank
    FROM customer_revenue
) t;

