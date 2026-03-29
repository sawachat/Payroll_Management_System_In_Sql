SELECT ROUND(SUM(order_details.quantity * pizzas.price), 2) AS total_revenue
FROM order_details
JOIN pizzas 
     ON pizzas.pizza_id = order_details.pizza_id;

-- identify the highest price pizza
select pizza_types.name, pizzas.price from pizza_types join pizzas
on pizza_types.pizza_type_id = pizzas.pizza_type_id order by pizzas.price desc limit 1;

-- identify the most common pizzas size ordered
select * from pizzahut.order_details;

SELECT pizzas.size, 
       COUNT(order_details.order_details_id) AS order_count
FROM pizzas
JOIN order_details 
     ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizzas.size
ORDER BY order_count DESC
LIMIT 0, 1000;

-- list the top 5 most ordered pizza types along with their quantities.
SELECT pizza_types.name, SUM(order_details.quantity) AS total_quantity
FROM pizza_types
JOIN pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.name
ORDER BY total_quantity DESC
LIMIT 1000;

