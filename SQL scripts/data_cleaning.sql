select * from customers;
select * from orderdetails;
select * from orders;
select * from products;

-- Checking for null or blank values in all tables

select * 
from customers
where 
	customer_id is null or customer_id = "" or
    name is null or name = "" or  
    location is null or location = "" or  
    Gender is null or Gender = "";

    
select * 
from orderdetails
where 
	order_id is null or order_id = "" or
    product_id is null or product_id = "" or  
    quantity is null or quantity = "" or  
    price_per_unit is null or price_per_unit = "";
    
select * 
from Orders
where 
	order_id is null or order_id = "" or
    order_date is null or order_date = "" or  
    customer_id is null or customer_id = "" or  
    total_amount is null or total_amount = "";

select * 
from products
where 
	product_id is null or product_id = "" or
    name is null or name = "" or  
    category is null or category = "" or  
    price is null or price = "";
    
-- checking for duplicate order ids in orders table

select
	order_id, count(order_id) as id_count
from orders
group by order_id
having count(order_id)>1;