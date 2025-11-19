--
--Dimensions Exploration


select distinct
sales_amount
from gold.fact_sales


--explore countries oure customers come from
select distinct country 
from gold.dim_customers

--explore categories "the major division"
select distinct category, subcategory, product_name 
from gold.dim_products
order by 1,2,3