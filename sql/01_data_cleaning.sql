--BASIC DATA CHECK
select top 10 * from superstore_sales
go

SELECT COUNT(*) AS total_rows
FROM superstore_sales
go

--Check NULLs
SELECT
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS sales_nulls,
    SUM(CASE WHEN Order_Date IS NULL THEN 1 ELSE 0 END) AS date_nulls
FROM superstore_sales
go

CREATE OR ALTER VIEW dbo.clean_sales AS
SELECT
    Order_ID,
    Order_Date,
    Customer_Name,
    Segment,
    Region,
    Category,
    Sub_Category,
    Sales,
    Profit
FROM dbo.superstore_sales
WHERE Sales IS NOT NULL;
GO

