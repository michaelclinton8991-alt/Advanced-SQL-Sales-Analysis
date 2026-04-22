
--Describe Clean_Sales table
exec sp_help 'clean_sales'

-- Customer Ranking
select customer_name,
sum(sales) as total_sales,
rank() over (order by sum(sales) DESC) as sales_rank,
dense_rank() over (order by sum(sales) DESC) as sales_dense_rank
from clean_sales
group by customer_name;

--Month over Month growth
with monthly_sales as 
(
			select DATEFROMPARTS(
				year(order_date), 
				month(order_date),
				1) as month,
sum(sales) as monthly_sales
from clean_sales
group by DATEFROMPARTS(
				year(order_date),
				month(order_date),
				1)
)
select month, monthly_sales,
	lag(monthly_sales) over (order by month) as prev_month_sales,
	monthly_sales - lag(monthly_sales) over (order by month) as growth,
	lead(monthly_sales) over (order by month) as next_month_sales
from monthly_sales;

-- Running Total
select order_date,
	   sum(sales) over (order by order_date) as running_total
from clean_sales;

with daily_sales as
(
select order_date,
       sum(sales) as daily_sales
from clean_sales
group by order_date
) 
select order_date, 
		daily_sales,
	   sum(daily_sales) over (order by order_date) as running_total
from daily_sales
order by order_date;


