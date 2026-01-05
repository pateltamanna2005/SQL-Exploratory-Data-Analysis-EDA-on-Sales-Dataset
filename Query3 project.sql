--find the total Sales
select sum(sales_amount) from [dbo].[gold.fact_sales];
--find how many items are sold
select sum(quantity) from [dbo].[gold.fact_sales];

-- find the average selling price
select avg(price) from [dbo].[gold.fact_sales];
--find the total number of orders
select count(distinct order_number) from [dbo].[gold.fact_sales];
--find the total nnumber of prodducts
select count(product_key) from [dbo].[gold.dim_products];
--find the total number of customers
select count(customer_id)from [dbo].[gold.dim_customers];
--find the total number of customer that has placed an order
select count(distinct customer_key)as total_customers from [dbo].[gold.fact_sales];

-- Generate a report that shows all key metrics of the business

SELECT 'Total Sales' AS measure_name,
       SUM(sales_amount) AS measure_value
FROM [dbo].[gold.fact_sales]

UNION ALL

SELECT 'Total Quantity',
       SUM(quantity)
FROM [dbo].[gold.fact_sales]

UNION ALL

SELECT 'Average Price',
       AVG(price)
FROM [dbo].[gold.fact_sales]

UNION ALL

SELECT 'Total Orders',
       COUNT(DISTINCT order_number)
FROM [dbo].[gold.fact_sales]

UNION ALL

SELECT 'Total Products',
       COUNT(product_key)
FROM [dbo].[gold.dim_products]

UNION ALL

SELECT 'Total Customers',
       COUNT(customer_key)
FROM [dbo].[gold.dim_customers];