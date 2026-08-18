-- top 10 customers with highest order count and revenue count

select c.customer_id, c.name, round(sum(o.total_amount),0) as total_order_amount
from customers c left join orders o 
on c.customer_id = o.customer_id
group by c.customer_id, c.name
order by total_order_amount desc;

select c.customer_id, c.name, round(avg(o.total_amount),0) as avg_order_amount, count(o.order_id) as total_no_orders
from customers c left join orders o 
on c.customer_id = o.customer_id
group by c.customer_id, c.name
having count(o.order_id)>2
order by avg_order_amount desc;

select c.customer_id, c.name, count(o.total_amount) as total_no_orders
from customers c left join orders o 
on c.customer_id = o.customer_id
group by c.customer_id, c.name
order by total_no_orders desc;

-- gender wise distribution of order count and revenue

select c.gender, sum(o.total_amount) as total_order_amount
from customers c left join orders o
on c.customer_id = o.customer_id
group by c.gender
order by total_order_amount; 

select c.gender, count(o.order_id) as total_orders
from customers c left join orders o
on c.customer_id = o.customer_id
group by c.gender
order by total_orders;

-- Who among the genders has highest order amount

with cte as ( select c.customer_id, c.name, c.gender, round(sum(o.total_amount),0) as total_order_amount
from customers c left join orders o 
on c.customer_id = o.customer_id
group by c.customer_id, c.name, c.gender),

cte2 as (select *, 
	row_number() over(partition by gender order by total_order_amount desc) as spending_rank
from cte )

select* from cte2
where spending_rank between 1 and 5;