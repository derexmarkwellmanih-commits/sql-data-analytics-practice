PRAGMA foreign_keys = ON;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    city TEXT
);


CREATE TABLE sales1 (
order_id integer PRIMARY KEY,
customer_id integer not null,
product text,
revenue integer,
foreign key (customer_id) 
REFERENCES customers(customer_id) 
);
 

INSERT INTO customers VALUES
(1, 'Asha', 'Chennai'),
(2, 'Rahul', 'Shillong'),
(3, 'Neha', 'Mumbai'),
(4, 'David', 'Chennai'),
(5, 'Meera', 'Bengaluru');

INSERT INTO sales1 VALUES
(101, 1,'Laptop', 55000),
(102, 2,'Mouse', 800),
(103, 1,'Keyboard', 1500),
(104, 3,'Phone', 25000),
(105, 4,'Monitor', 12000),
(106, 2,'Headphones', 2500);

select * from customers;

select * from sales1;

select 
c.customer_name,
c.city,
s.order_id,
s.product,
s.revenue
from customers as c 
inner join sales1 as s 
on c.customer_id = s.customer_id;


select 
c.customer_name,
c.city,
s.order_id,
s.product,
s.revenue
from customers as c
left join sales1 as s
on c.customer_id = s.customer_id;

select c.customer_id, c.customer_name
from customers as c 
left join sales1 as s
  on c.customer_id = s.customer_id
  where s.order_id is NULL;
 
 
 select 
 c.customer_name,
 c.city,
 s.order_id,
 s.product,
 s.revenue
 from customers as c
 left join sales1 as s
 on c.customer_id = s.customer_id
 where s.order_id is null;


SELECT
c.customer_name,
s.product,
s.revenue
from customers as c
inner join sales1 as s 
on c.customer_id = s.customer_id;

SELECT
c.customer_name,
s.order_id,
s.revenue,
s.product
from customers as c
left join sales1 as s
on c.customer_id = s.customer_id;


select c.customer_name, s.order_id
from customers as c 
left join sales1 as s
on c.customer_id = s.customer_id
where s.order_id is NULL;

select 
c.customer_name,
s.order_id,
s.product,
coalesce(sum(s.revenue),0) as total_revenue
from customers as c 
left join sales1 as s 
on c.customer_id = s.customer_id
group by c.customer_id, c.customer_name
order by total_revenue desc;

select 
c.customer_name,
count(s.order_id) as count_orders,
s.order_id
from customers as c 
left join sales1 as s 
on c.customer_id = s.customer_id
group by c.customer_id,c.customer_name
order by count_orders desc, c.customer_name;


SELECT
c.customer_name,
c.city,
s.order_id,
s.revenue,
sum(s.revenue) as total_revenue
from customers as c 
inner join sales1 as s 
on c.customer_id = s.customer_id
group by c.city
order by total_revenue desc;

select 
c.customer_id,
c.customer_name,
s.order_id,
sum(s.revenue) as total_spend
from customers as c 
inner join sales1 as s 
on c.customer_id = s.customer_id
group by c.customer_name, c.customer_id
having sum(s.revenue) > 10000
order by total_spend desc;

SELECT
c.customer_id,
c.customer_name,
coalesce(sum(s.revenue),0) as total_revenue,
case 
when coalesce(sum(s.revenue),0) >= 20000
then 'high_value'
when coalesce(sum(s.revenue),0) >= 10000
then 'medium_value'
when coalesce(sum(s.revenue),0) >= 0
then 'low_value'
else 'no_purchase'
end as cutomer_segment 
from customers as c 
left join sales1 as s 
on c.customer_id = s.customer_id
group by c.customer_id, c.customer_name
order by total_revenue desc;
