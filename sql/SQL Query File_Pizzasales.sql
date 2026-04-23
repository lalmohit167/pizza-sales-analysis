CREATE DATABASE PROJECT;
USE PROJECT;
/*Create Orders table to insert data
CREATE TABLE ORDERS(
Order_ID INT PRIMARY KEY,
Order_Date date,
Order_Time time);*/
/*Create Order details table to insert data
CREATE TABLE ORDER_DETAILS(
Order_Details_ID INT PRIMARY KEY,
Order_ID INT NOT NULL,
Pizza_ID TEXT NOT NULL,
Quantity INT NOT NULL);*/

-- total number of orders placed 
SELECT COUNT(order_id) as total_orders from orders;

-- total revenue of pizza sales 
SELECT ROUND(SUM(order_details.quantity * pizzas.price),2) as TotalSales 
from order_details join pizzas 
on pizzas.pizza_id = order_details.pizza_id;

SELECT order_details.quantity * pizzas.price as TotalSales 
from order_details join pizzas 
on pizzas.pizza_id = order_details.pizza_id;

-- Check for null values
SELECT 
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS null_orders,
    SUM(CASE WHEN pizza_id IS NULL THEN 1 ELSE 0 END) AS null_pizzas
FROM order_details;

-- Identify highest pizza price
SELECT pizza_types.name, pizzas.price
from pizza_types join pizzas 
on pizza_types.pizza_type_id = pizzas.pizza_type_id
order by pizzas.price DESC LIMIT 1; 

-- most commonly ordered pizzas 
SELECT pizza_types.name, order_details.quantity as quantity
from pizza_types join pizzas 
on pizza_types.pizza_type_id = pizzas.pizza_type_id
join order_details
on order_details.pizza_id = pizzas.pizza_id
group by pizza_types.name order by quantity DESC LIMIT 5;

SELECT pizza_types.name, SUM(order_details.quantity) as quantity
from pizza_types join pizzas 
on pizza_types.pizza_type_id = pizzas.pizza_type_id
join order_details
on order_details.pizza_id = pizzas.pizza_id
group by pizza_types.name order by quantity DESC LIMIT 5;

-- total quantity ordered of each category  
SELECT pizza_types.category, SUM(order_details.quantity) as quantity 
from pizza_types join pizzas 
on pizza_types.pizza_type_id = pizzas.pizza_type_id
join order_details 
on order_details.pizza_id = pizzas.pizza_id
group by pizza_types.category order by quantity desc;

-- top revenue generating pizzas 
SELECT pizza_types.name, ROUND(SUM(order_details.quantity * pizzas.price), 2) AS total_revenue
FROM pizza_types 
JOIN pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.name
ORDER BY total_revenue DESC
LIMIT 5;
