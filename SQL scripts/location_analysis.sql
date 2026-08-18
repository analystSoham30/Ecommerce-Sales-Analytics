select * from customers;
select * from orders;

-- Which customers have not ordered?
-- Left-join helps in importing all customers who are present in the companies database, 
-- This helps in finding out customers who have not placed any orders according to the given orders table.
-- based on the locations of the customers who have not ordered the company can find out why the customers of that specific location are not interested.

select c.customer_id, c.name
from customers c left join orders o
on c.customer_id = o.customer_id
where order_id is null;


-- Which cities have highest revenue and total count of order.
-- inner join is used to fetch the cities from the customers table and the total order value for each city is calculated by using the group by function.

select c.location, sum(o.total_amount) as total_order_value
from customers c inner join orders o
on c.customer_id = o.customer_id
group by c.location
order by sum(o.total_amount) desc
limit 5;

-- business insight: Pune, lucknow, Ahmedabad, Indore and Bangalore are 
-- the best performers in terms of order value, the firm can focus on pushing it's products in low performing cities.

-- inner join is used to fetch the cities from the customers table 
-- and the total order count for each city is calculated by using the group by function. 

select c.location, count(*) as total_order_count
from customers c inner join orders o
on c.customer_id = o.customer_id
group by c.location
order by count(*) desc
limit 5;

-- business insight: Pune, Ahmedabad, Lucknow, Nagpur and Bangalore are 
-- the best performers in terms of order count, the firm can focus on pushing it's products in low performing cities.

-- table for the above two queries
select *
from customers c inner join orders o
on c.customer_id = o.customer_id;


-- Avg order value for each city
-- again inner join is used to join customers and orders table to finally fetch the avg order value.

select c.location, avg(o.total_amount) as avg_order_value, count(*) as total_order_count
from customers c inner join orders o
on c.customer_id = o.customer_id
group by c.location
order by avg(o.total_amount) desc;
