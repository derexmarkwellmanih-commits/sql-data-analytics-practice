

Create table sales (
  order_id integer,
  product text,
  category text,
  revenue integer,
  city text
  );
  
 insert into sales VALUES
(1, 'Laptop', 'Electronics', 55000, 'Chennai'),
(2, 'Mouse', 'Accessories', 800, 'Shillong'),
(3, 'Phone', 'Electronics', 25000, 'Mumbai'),
(4, 'Keyboard', 'Accessories', 1500, 'Chennai'),
(5, 'Monitor', 'Electronics', 12000, 'Bengaluru'),
(6, 'Headphones', 'Accessories', 2500, 'Mumbai'),
(7, 'Tablet', 'Electronics', 18000, 'Shillong'),
(8, 'Webcam', 'Accessories', 2200, 'Chennai');

select * from sales;


select product, revenue
from sales;

select order_id, revenue
from sales;


select order_id, revenue, city, category
from sales;


|

select category, revenue
from sales
where revenue > 10000;

select city, category, revenue
from sales
where category = 'Electronics';
 

select order_id, category, revenue
from sales
where category = 'Accessories';

select *
from sales
where category = 'Electronics'
or revenue > 10000;

select *
from sales
where revenue < 10000
and city = 'Shillong';

select * from sales

select *
from sales 
order by revenue asc
limit 3;

select *
from sales
where revenue > 10000
order by revenue DESC
limit 5;


select *
from sales
where category = 'Electronics'
order by revenue DESC
limit 3;



select * from sales


select product, city
from sales
where city = 'Shillong'
;

select product, revenue
from sales
where revenue < 3000
order by revenue asc;

select revenue
from sales
order by revenue desc
limit 3;

select product, revenue, category
from sales
where category = 'Electronics'
And revenue > 15000
order by revenue desc
limit 2;
