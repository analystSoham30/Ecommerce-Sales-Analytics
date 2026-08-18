describe customers;
describe orderdetails;
describe orders;
describe products;

create view vw_location_analysis as 
select c.location, sum(o.total_amount) as total_revenue, avg(o.total_amount) as avg_order_value, count(*) as total_order_count
from customers c inner join orders o
on c.customer_id = o.customer_id
group by c.location
order by c.location;

create view vw_product_analysis as
select od.product_id, p.name, p.category, sum(od.quantity)as total_units_sold, sum(od.quantity * od.price_per_unit) as total_revenue
from orderdetails od inner join products p
on od.product_id = p.product_id
group by od.product_id, p.name, p.category;

create view vw_category_analysis as
select p.category, sum(od.quantity)as total_units_sold, sum(od.quantity * od.price_per_unit) as total_revenue
from orderdetails od inner join products p
on od.product_id = p.product_id
group by p.category;

create view vw_customer_analysis as
select c.customer_id, c.name, 
	round(sum(o.total_amount),0) as total_revenue, 
    count(o.order_id) as total_orders, round(avg(o.total_amount),0) as avg_order_value
from customers c left join orders o 
on c.customer_id = o.customer_id
group by c.customer_id, c.name;

create view vw_gender_analysis as 
select c.gender, sum(o.total_amount) as total_revenue, 
	count(o.order_id) as total_orders, round(avg(o.total_amount),0) as avg_order_value
from customers c left join orders o
on c.customer_id = o.customer_id
group by c.gender;

create view product_combos as
with distinctorderitems as (
    select distinct
        od.order_id,
        p.name as product_name
    from orderdetails od
    join products p
        on od.product_id = p.product_id
),

ordercombinations as (
    select
        order_id,
        group_concat(product_name
                     order by product_name
                     separator ', ') as product_combo,
        count(*) as product_count
    from distinctorderitems
    group by order_id
)

select
    product_combo,
    count(*) as number_of_orders
from ordercombinations
where product_count > 1
group by product_combo
having number_of_orders > 2
order by number_of_orders desc;


rename table product_combos to vw_product_combos;

create view vw_monthly_sales as
select year(order_date) as year, monthname(order_date) as month_name, month(order_date) as month_no, 
	count(*) as ordercount, sum(total_amount) as total_revenue
from orders
group by year(order_date), monthname(order_date), month(order_date)
order by year, month_no;


