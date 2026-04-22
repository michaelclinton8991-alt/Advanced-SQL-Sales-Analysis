Advanced SQL Sales Analysis – Superstore Dataset

📌 Project Overview

This project analyzes sales data from a retail superstore to uncover revenue trends, top-performing regions and customers, and products with declining sales.
The goal is to demonstrate advanced SQL skills and business-oriented data analysis relevant to MIS / Data Analyst roles.

The analysis focuses on decision-making insights, not just queries.

🎯 Business Objectives

Identify top revenue-contributing regions
Find top customers by total revenue
Detect products with declining month-over-month sales
Support management with data-backed insights

🗂 Dataset Details

Source: Superstore Sales Dataset (Kaggle)
Table / View Used: clean_sales

Columns:

Order_ID
Order_Date
Customer_Name
Segment
Region
Category
Sub_Category
Sales
Profit

🛠 Tools & Technologies

SQL Server (T-SQL)

CTEs

Window Functions (RANK, LAG)

Aggregations & Date Functions

📋 Prerequisites

- SQL Server Management Studio (SSMS) or any SQL Server client
- Basic knowledge of SQL and T-SQL
- Access to the Superstore Sales Dataset from Kaggle (or use the provided CSV)

🚀 Setup

1. Clone or download this repository.
2. Import the dataset from `dataset/superstore.csv` into your SQL Server database.
3. Run the SQL scripts in the `sql/` directory in order:
   - `01_data_cleaning.sql`: Cleans and prepares the data.
   - `02_basic_analysis.sql`: Performs basic aggregations.
   - `03_window_functions.sql`: Applies window functions for ranking and trends.
   - `04_business_insights.sql`: Generates business insights.

📖 Usage

Execute the SQL queries in your preferred SQL client to analyze the data. Each script builds upon the previous one, starting from data cleaning to final insights. Review the comments in each file for detailed explanations.

🔎 Analysis Performed

1. Region-wise Revenue Ranking

Calculated total sales by region

Ranked regions based on revenue contribution

Business Use:
Helps identify core markets driving maximum revenue.

2. Top 10 Customers by Revenue

Aggregated sales at customer level

Ranked customers by total revenue

Business Use:
Highlights high-value customers and potential dependency risk.

3. Products with Declining Sales (MoM)

Aggregated monthly sales at sub-category level

Used LAG() to compare month-over-month performance

Identified products showing sales decline

Business Use:
Helps detect demand drop, pricing issues, or product lifecycle problems.

📈 Key Insights

The West region contributes the highest share of total revenue.

A small set of top customers generates a significant portion of overall sales.

Multiple sub-categories show month-over-month sales decline, indicating potential performance issues.

Revenue trends vary across time, highlighting the importance of continuous monitoring.

🧠 SQL Concepts Demonstrated

Data aggregation using SUM
Ranking using RANK() OVER()
Time-based analysis using DATEFROMPARTS
Trend comparison using LAG()
Structured queries using CTEs

Project Structure
Advanced_SQL_Sales_Analysis/
│
├── dataset/
│   └── superstore.csv
├── sql/
│   ├── 01_data_cleaning.sql
│   ├── 02_basic_analysis.sql
│   ├── 03_window_functions.sql
    ├── 04_business_insights.sql
├── README.md


Conclusion

This project demonstrates the ability to:

Translate raw sales data into business insights
Use advanced SQL techniques for real-world analysis
Answer management-focused questions using data