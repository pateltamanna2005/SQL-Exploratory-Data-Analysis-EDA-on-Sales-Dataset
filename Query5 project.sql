-- Which 5 products generate the highest revenue?

SELECT TOP 5
    p.product_key,
    p.product_name,
    SUM(s.sales_amount) AS total_revenue
FROM [dbo].[gold.dim_products] AS p
JOIN [dbo].[gold.fact_sales] AS s
    ON p.product_key = s.product_key
GROUP BY
    p.product_key,
    p.product_name
ORDER BY
    total_revenue DESC;
---Using Rank
select 
* 
from
(
SELECT 
    p.product_key,
    p.product_name,
	sum(s.sales_amount)total_revenue,
    row_number()over(order by SUM(s.sales_amount) desc) AS ranks
FROM [dbo].[gold.dim_products] AS p
JOIN [dbo].[gold.fact_sales] AS s
    ON p.product_key = s.product_key
GROUP BY
    p.product_key,
    p.product_name)t where ranks<=5;
--what are the 5 worst-performing products in terms of sales?
select top 5 p.product_name,sum(s.sales_amount)total_sale_amount from [dbo].[gold.dim_products] as p
left join [dbo].[gold.fact_sales] as s on  p.product_key=s.product_key
where s.sales_amount IS NOT NULL
group by p.product_name
order by total_sale_amount;

---Using Rank
select 
*
from
(
select  p.product_name,
        sum(s.sales_amount)total_sale_amount,
		row_number()over(order by sum(s.sales_amount))ranks from
		[dbo].[gold.dim_products] as p
left join [dbo].[gold.fact_sales] as s on  p.product_key=s.product_key
where s.sales_amount IS NOT NULL
group by p.product_name)t
where ranks<=5;
--find the top 10 customers who have generated the highest revenue
select top 10
c.customer_key,
c.first_name,
c.last_name,
sum(f.sales_amount) as total_revenue
from [dbo].[gold.fact_sales] as f
left join [dbo].[gold.dim_customers] as c
on c.customer_key=f.customer_key
group by 
c.customer_key,
c.first_name,
c.last_name
order by total_revenue desc;
--The 3 customers with the fewest orders placed
select top 3
c.customer_key,
c.first_name,
c.last_name,
count(distinct order_number) total_order
from [dbo].[gold.fact_sales] as f
left join [dbo].[gold.dim_customers] as c
on c.customer_key=f.customer_key
group by 
c.customer_key,
c.first_name,
c.last_name
order by total_order asc;