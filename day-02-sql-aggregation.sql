select count(*) as total_orders
from sales;

select count(revenue) as total_no
from sales;
 
select sum(revenue) as total_revenue
from sales;

select avg(revenue) as average_order_value
from sales;

select min(revenue) as lowest_order
from sales;

select max(revenue) as highest_order
from sales;

select
count(*) as total_orders,
sum(revenue) as total_revenue,
round(avg(revenue)) as average_order_value,
min(revenue) as lowest_order,
max(revenue) as highest_order
from sales;


SELECT
city,
sum(revenue) as total_revenue
from sales
group by city
order by total_revenue desc;

select
city,
category,
sum(revenue) as total
from sales
group by city
order by total desc;


select 
order_id,
category,
city,
sum(revenue) as total_revenue
from sales
group by order_id
order by total_revenue DESC;

select 
city,
sum(revenue) as total_revenue
from sales
group by city
having sum(revenue) > 10000
order by total_revenue desc;



select 
order_id,
city,
sum(revenue) as total
from sales
group by order_id
having sum(revenue) < 30000
order by total desc;

select 
city,
sum(revenue) as total_revenue
from sales
where category = 'Electronics'
group by city
having sum(revenue) > 15000
order by total_revenue desc;


select 
order_id,
city,
sum(revenue) as total_revenue
from sales
where category = 'Electronics'
having avg(revenue) > 10
order by total_revenue desc;



select 
city,
sum(revenue) as total_revenue
from sales
where category = 'Electronics'
group by city 
having sum(revenue) > 15000
order by total_revenue desc;



select 
city,
count(revenue) as order_by_city
from sales
group by city;

select 
city,
order_id
from sales;

select 
category,
sum(revenue) as total_revenue
from sales
group by category;

select 
city,
avg(revenue) as average_order_value
from sales
group by city;


SELECT
city,
sum(revenue) as total_revenue
from sales
group by city
having sum(revenue) > 20000;

select 
category,
sum(revenue) as total_revenue
from sales
group by category
order by total_revenue DESC
limit 2;

select 
city,
category,
sum(revenue) as total_revenue
from sales
where category = 'Electronics'
group by city
having sum(revenue) > 15000
order by total_revenue DESC;
