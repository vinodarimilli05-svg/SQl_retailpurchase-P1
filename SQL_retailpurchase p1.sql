-- sql reatil  sales analysis project
create database retail
use retail

--create table
create table retail(
						transactions_id int primary key,
						sale_date date,
						sale_time time,	
						customer_id int,
						gender varchar(20),
						age int	,
						category varchar(20),	
						quantiy int	,
						price_per_unit float,
						cogs float,
						total_sale int,
						)

select  * from retail
order by age desc

--count employes 
select
count(*)as total_count
from retail

--data cleaning remove null values

select  * from retail
where transactions_id is  null 

select  * from retail
where 
 transactions_id is  null 
 or
 sale_date is  null 
 or
 sale_time is  null  
 or
 customer_id is  null 
 or
 gender is  null 
 or
 age is  null 
 or
category is  null
or
 quantiy is  null
or
 price_per_unit is  null
 or
 cogs is  null
 or
 total_sale is  null

 --delete null values
delete  from retail
where 
 transactions_id is  null 
 or
 sale_date is  null 
 or
 sale_time is  null  
 or
 customer_id is  null 
 or
 gender is  null 
 or
 age is  null 
 or
category is  null
or
 quantiy is  null
or
 price_per_unit is  null
 or
 cogs is  null
 or
 total_sale is  null

 --data exploration
 select count(*) from retail

 --how  many we have unique customers
 select count(distinct customer_id )from retail

 select distinct category from retail

  select * from retail

  --data analysis & business key problems

  --1)write a querry to retrive all columns for sales made on'2022-11-05'

  select * from retail
  where sale_date ='2022-11-05'

  --2)write a sql querry to retrive all transactions where the category
  --id clothing and the quantity sold id more than 10 in the month of  nov-2022

  select * from retail
  where category='clothing'
  and 
  quantiy>=3
  and
  sale_date ='2022-11-05'

--3)write a querry to calculate the total sales  for each category
select category,
sum(total_sale)as toatl_sale,
count(*) total_quantiy 
from retail
group by category

--4)write a querry t0 find the average age of customers
--who purchased 1item from the beauty
select  
avg(age) as avg_age
from retail
where category='beauty'

--5)write a querry a find all transactions
--where the total_sale is greater than 1000
select * from retail
where total_sale>1000

--6)write a querry for each transactions by  each gender by category 
select 
category,
 gender ,
count(*)as toatl_transactions
from retail
group by category,
gender

--7)write a querry to calculate the average sale for each month
--find out best selling month in each year
select * from 
(
select 
year(sale_date)as year,
month(sale_date)as month,
avg(total_sale) as avg_sale,
rank() over(partition by year(sale_date) 
order by avg(total_sale)desc) as rank
from retail
group by year(sale_date),
month(sale_date)
)as table1
where rank =1

--8)wriet a querry to find a top 5 customers on highest sale
select top 5
customer_id,
sum(total_sale) as total_sale
from retail
group by customer_id
order by total_sale desc

--9)write a querry to find a unique customers by who purchased by each category
select category,
count(distinct customer_id)as count_distinct
from retail
group by category

--10)write a querry to create each shift and number of orders 
--example morning<12,afternoon between 12 & 17,evening >17
with hourly_sale as
(
    select
       case
            when datepart(hour, sale_time) < 12 then 'morning'
            when datepart(hour, sale_time) between 12 and 17 then 'afternoon'
            else 'evening'
        end as shift
    from retail
)
select
    shift,
    count(*) as total_orders
from hourly_sale
group by shift