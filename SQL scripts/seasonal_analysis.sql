select * from orders;

-- first need to find the timeline of the given orders data
select min(order_date) as first_order_date, max(order_date) as last_order_date
from orders;

/* The orders data ranges from 1st January 2023 till 20th June 2024 (approx. 1.5 years) */

-- monthly distribtuion of orders and total_revenue

	
select year(order_date) as year, monthname(order_date) as month_name, count(*) as ordercount, sum(total_amount) as total_order_value
from orders
group by year(order_date), monthname(order_date)
order by total_order_value desc;

/* Business insight: The best performing month is April 2024 and worst performing month is June 2024 */


-- MOM order count and revenue

with cte as (		
        select year(order_date) as year, month(order_date) as month_number, monthname(order_date) as month_name, count(*) as ordercount, sum(total_amount) as total_order_value
		from orders
		group by year(order_date), month(order_date), monthname(order_date)
)

select *,
	lag(total_order_value) over(order by year, month_number) as last_month_ordervalue,
    round((total_order_value - lag(total_order_value) over(order by year, month_number))*100/total_order_value,2) as percent_change_ordervalue
from cte;

/* Business insight: Their is a constant decilne in order value from June 2023 till september 2023
their is a sudden spike of 17.74 % in decemeber 2023 which can be further investigated
steep decline in Jun 2024 which can also be investigated*/


    
  
   
   
    