--Total Sales & Profit
select sum(sales) as total_sales,
sum(profit) as total_profit
from superstore_sales 
where sales is not null;

--Sales by Region
select Region, sum(sales) as total_sales
from clean_sales
group by Region
order by total_sales DESC;  

--Sales by Category
select Category, sum(sales) as total_sales
from clean_sales
group by Category
order by total_sales;
