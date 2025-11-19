--Date Range Exploration 
--find the date of the first and last order
-- how many years of sales are available
select min(order_date) firstorder_date, 
 max(order_date) lastorder_date,
 datediff(year, min(order_date),max(order_date)) as order_range_months
from gold.fact_sales

--find the youngest and the oldest customer
select 
min(birthdate) as oldest_birthdate,
datediff(year, min(birthdate), getdate()) as oldest_age,
max(birthdate) as youngeest_birthdate,
datediff(year, max(birthdate), getdate()) as youngest_age
from gold.dim_customers
