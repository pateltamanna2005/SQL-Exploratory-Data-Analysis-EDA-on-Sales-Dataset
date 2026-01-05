--find the first date and last date
select 
min(order_date)first_order_date,
max(order_date)last_order_date,
datediff(year,min(order_date),max(order_date))as Order_range_year
from [dbo].[gold.fact_sales];

--find the youngest and oldest customer
select
min(birthdate) old_customer,
max(birthdate) young_customer,
datediff(year,min(birthdate),getdate())old_today_age,
datediff(year,max(birthdate),getdate())yound_tody_age
from [dbo].[gold.dim_customers];