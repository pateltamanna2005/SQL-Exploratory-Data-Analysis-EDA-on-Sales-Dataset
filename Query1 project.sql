--explore all the country our customer come from.
select distinct(country) from [dbo].[gold.dim_customers];

--explore all categories "The major Divisions"
select distinct category,subcategory,product_name from [dbo].[gold.dim_products]
order by 1,2,3;