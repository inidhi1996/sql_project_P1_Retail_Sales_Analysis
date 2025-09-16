--SQL PROJECT P1- Retail Sales Analysis

--CREATE TABLE
--DROP TABLE IF EXISTS retail_sales;
--CREATE TABLE retail_sales
--	(
--		transactions_id INT PRIMARY KEY,
--		sale_date DATE,
--		sale_time TIME,
--		customer_id INT,
--	gender VARCHAR(15),
--		age INT,
--		category VARCHAR(20),
--		quantiy INT,
--		price_per_unit FLOAT,
--		cogs FLOAT,
--		total_sale FLOAT,
--	);
--select * from reail_sales;

--
select * from [dbo].['SQL - Retail Sales Analysis_utf$'];

alter table [dbo].['SQL - Retail Sales Analysis_utf$']
add constraint pk_transaction_id primary key ([transactions_id]);

SELECT * 
FROM sys.tables 
WHERE name = '[dbo].[retail_sales]';

-- Find NULL values
select * from [dbo].['SQL - Retail Sales Analysis_utf$']
where transactions_id is null;

select * from [dbo].['SQL - Retail Sales Analysis_utf$']
where sale_date is null;

-- Find NULL values from all the columns in one go
select * from [dbo].['SQL - Retail Sales Analysis_utf$']
where
	transactions_id is null
	OR
	sale_date is null
	OR
	sale_time is null
	OR
	customer_id is null
	or
	gender is null
	or 
	age is null
	or
	category is null
	or
	quantiy is null
	or
	price_per_unit is null
	or
	cogs is null
	or
	total_sale is null;
--
--DATA CLEANING - Delete all the rows that contains NULL values
DELETE from [dbo].['SQL - Retail Sales Analysis_utf$']
where
	transactions_id is null
	OR
	sale_date is null
	OR
	sale_time is null
	OR
	customer_id is null
	or
	gender is null
	or 
	age is null
	or
	category is null
	or
	quantiy is null
	or
	price_per_unit is null
	or
	cogs is null
	or
	total_sale is null;
--
Select count(*) from [dbo].['SQL - Retail Sales Analysis_utf$'];

select * from [dbo].['SQL - Retail Sales Analysis_utf$'];

--DATA EXPLORATION
-- 1. How many total sales we have?
SELECT Count(*) as total_sales from [dbo].['SQL - Retail Sales Analysis_utf$'];
--Answer -> 1987--

-- 2. How many unique customers are there? 
select count(distinct customer_id) as total_customers from [dbo].['SQL - Retail Sales Analysis_utf$'];
--Answer -> 155  -- There might be dublicates so we should check distinct customers--

-- 3. How many unique categories are there?
select count(distinct category) as unique_category from [dbo].['SQL - Retail Sales Analysis_utf$'];
--Answer -> 3

-- 4. What are the distinct categories we have? Name them.
select distinct category from [dbo].['SQL - Retail Sales Analysis_utf$'];
-- Answer -> Beauty, Electronics, Clothing --

-- Data Analysis & Business Key Problems & Answers
-- My Analysis and Findings
-- Q.1 Write a sql query to retrieve all columns for sales made on '2022-11-05'
select * from [dbo].['SQL - Retail Sales Analysis_utf$'] 
where sale_date = '2022-11-05';

-- Q.2 Write a sql query to retrieve all transactions where the category is 'Clothing'and the quantity sold is more than 3 in the month of Nov-2022.
select * from [dbo].['SQL - Retail Sales Analysis_utf$'] 
where category = 'Clothing' 
and (sale_date between '2022-11-01' and '2022-11-30') 
and quantiy >3;

--OR

select * from [dbo].['SQL - Retail Sales Analysis_utf$'] 
where category = 'Clothing' 
and YEAR(sale_date) = 2022 and MONTH(sale_date) = 11 
and quantiy >3;

-- Q.3 Write a sql query to calculate the total sales (total_sale) for each category.
select category, 
SUM(total_sale) as total_sale, 
count(*) as total_orders 
from [dbo].['SQL - Retail Sales Analysis_utf$'] 
group by category;

-- Q.4 Write a sql query to	find the average age of customers who purchased item from the 'Beauty' category.
select AVG(age) as avg_age 
from [dbo].['SQL - Retail Sales Analysis_utf$'] 
where category = 'Beauty';

-- Q.5 Write a sql query to find all transactions where total_sale is greater than 1000.
select * from [dbo].['SQL - Retail Sales Analysis_utf$'] 
where total_sale >1000;

-- Q.6 Write a sql query to find the total number of transactions (transactions_id) made by each gender in each category.
select gender, category, 
COUNT(transactions_id) as total_id 
from [dbo].['SQL - Retail Sales Analysis_utf$'] 
group by gender, category 
order by gender;

-- Q.7 Write a sql query to calculate the average sale for each month. Find out the best selling month in each year.
select 
 sale_year,
 sale_month,
 avg_sale
 from 
(select 
	YEAR(sale_date) as sale_year,
	MONTH(sale_date) as sale_month,
	ROUND(avg(total_sale),2) as avg_sale,
	RANK() OVER(PARTITION BY YEAR(sale_date) order by avg(total_sale) desc) AS sales_rank
	from [dbo].['SQL - Retail Sales Analysis_utf$']
	group by YEAR(sale_date), MONTH(sale_date)
	) as t1
where sales_rank =1;

-- Q.8 Write a sql query to find the top 5 customers based on the highest total sales.
SELECT top 5 customer_id,
sum(total_sale) as total_sale
FROM [dbo].['SQL - Retail Sales Analysis_utf$'] 
GROUP BY customer_id 
order by sum(total_sale) desc;

-- Q.9 Write a sql query to find the number of unique customers who purchased item from each category.
select category, count(distinct customer_id) as unique_customers
from [dbo].['SQL - Retail Sales Analysis_utf$'] 
group by category;

--Q.10 Write a sql query to create each shift and number of orders (Example Morning is <=12, Afternoon between 12 & 17, Evening >17).
--CTE= Common table expression

WITH hourly_sale
AS
(
select *,
	CASE
		WHEN DATEPART(HOUR, sale_time) < 12 THEN 'Morning'
		WHEN DATEPART(HOUR, sale_time) between 12 and 17 THEN 'Afternoon'
		ELSE 'Evening'
	END AS shift_time
from [dbo].['SQL - Retail Sales Analysis_utf$']
) 
select shift_time,count(*) as total_order from hourly_sale group by shift_time;

--END OF PROJECT P1







