select * from orderdetails;
select * from products;

-- Highest and lowest sold product count and corresponding order value.

select od.product_id, p.name, sum(od.quantity)as total_units_sold, sum(od.quantity * od.price_per_unit) as total_revenue
from orderdetails od inner join products p
on od.product_id = p.product_id
group by od.product_id, p.name
order by sum(od.quantity) desc;

-- insight - Top 5 products will require minimum product promotions and marketing,
-- this capital can be moved to the poorly performing products. 

select od.product_id, p.name, sum(od.quantity) as total_units_sold, sum(od.quantity * od.price_per_unit) as total_revenue
from orderdetails od inner join products p
on od.product_id = p.product_id
group by od.product_id, p.name
order by sum(od.quantity * od.price_per_unit) desc;

-- Highest and lowest sold product count and corresponding revenue (Category wise)

-- inner join is used to fetch the categories from the products table 
-- and the total unit count and total revenue for each category is calculated by using the group by function. 
 -- Revenue is calculated by using quantity*price_per_unit of the orderdeatils table to avoid calculating it 
 -- based on the total_amount column, as the total_amount column has duplicates values due to the join on product_id

select p.category, sum(od.quantity) as total_units_sold, sum(od.quantity * od.price_per_unit) as total_revenue
from orderdetails od inner join products p
on od.product_id = p.product_id
group by p.category
order by sum(od.quantity) desc;

select p.category, sum(od.quantity) as total_units_sold, sum(od.quantity * od.price_per_unit) as total_revenue
from orderdetails od inner join products p
on od.product_id = p.product_id
group by p.category
order by sum(od.quantity * od.price_per_unit) desc;


-- top performing categories genderwise

WITH OrderCategoryTotals AS (
    -- Step 1: Pre-aggregate the spending per order and per category.
    -- This calculates the true cost from the line items and solves the fan-out issue.
    SELECT 
        od.order_id, 
        p.category, 
        SUM(od.quantity * od.price_per_unit) AS order_category_spend
    FROM 
        Orderdetails od
    JOIN 
        Products p ON od.product_id = p.product_id
    GROUP BY 
        od.order_id, 
        p.category
)

-- Step 2: Join our clean, summarized CTE data with Customers and Orders
SELECT 
    c.gender, 
    oct.category, 
    SUM(oct.order_category_spend) AS total_spent
FROM 
    Customers c
JOIN 
    Orders o ON c.customer_id = o.customer_id
JOIN 
    OrderCategoryTotals oct ON o.order_id = oct.order_id
GROUP BY 
    c.gender, 
    oct.category
ORDER BY 
    c.gender, 
    total_spent DESC;
    
select
	sum(total_amount)
from orders;



select * from orderdetails;

-- single/multi item orders

with cte as ( select order_id, sum(quantity) as total_items,
case
	when sum(quantity)>1 then "Multi item"
    else "Single item"
    end as order_category
from orderdetails
group by order_id )

select order_category, count(order_id) as total_orders
from cte
group by order_category;

-- single/multi product orders

with cte as( select order_id, count(distinct product_id) as total_products,
				case
					when count(distinct product_id)>1 then "Multi product"
					else "Single product"
					end as order_category
				from orderdetails
				group by order_id )

select order_category, count(order_id) as total_orders
from cte
group by order_category;


-- finding no. of orders with different product combinations

WITH DistinctOrderItems AS (
    -- Step 1: Get the unique products per order (ignores the duplicate line items issue)
    SELECT DISTINCT 
        od.order_id, 
        p.name AS product_name
    FROM Orderdetails od
    JOIN Products p ON od.product_id = p.product_id
),
OrderCombinations AS (
    -- Step 2: Combine the products into a single, sorted string per order
    -- Note: Use STRING_AGG() if you are on PostgreSQL or SQL Server
    SELECT 
        order_id, 
        GROUP_CONCAT(product_name ORDER BY product_name ASC SEPARATOR ', ') AS product_combo
    FROM DistinctOrderItems
    GROUP BY order_id
)
-- Step 3: Count how many times each exact combination appears
SELECT 
    product_combo, 
    COUNT(order_id) AS number_of_orders
FROM OrderCombinations
GROUP BY product_combo
ORDER BY number_of_orders DESC;