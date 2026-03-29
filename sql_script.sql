create database pizzahut;
select * from pizzahut.pizzas;
select * from pizzahut.pizza_type_id;

create table orders(
order_id int not null,
order_date date not null,
order_time time not null,
primary key(order_id)
);

DROP Table pizzas;

CREATE TABLE pizzas (
    pizza_id VARCHAR(50),
    pizza_type_id VARCHAR(50),
    size VARCHAR(10),
    price DOUBLE
);

select * from pizzahut.orders;

create table orders_details(
order_details_id int not null,
order_id int not null,
pizza_id text not null,
quantity int not null,
primary key(order_details_id)
);

SELECT * 
FROM pizzahut.order_details
LIMIT 0, 1000;
show Tables;

SELECT ROUND(SUM(order_details.quantity * pizzas.price), 2)
FROM order_details
JOIN pizzas 
ON pizzas.pizza_id = order_details.pizza_id;

-- identify the highest price pizza
SELECT pizza_types.name, pizzas.price
FROM pizza_types
JOIN pizzas 
ON pizza_types.pizza_type_id = pizzas.pizza_type_id
ORDER BY pizzas.price DESC
LIMIT 1;

-- identify the most common pizzas size ordered
select * from pizzahut.order_details;

SELECT pizzas.size, COUNT(order_details.order_details_id) AS order_count
FROM pizzas
JOIN order_details 
ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizzas.size
ORDER BY order_count DESC;

-- list the top 5 most ordered pizza types along with their quantities.
SELECT pizza_types.name, SUM(order_details.quantity) AS quantity
FROM pizza_types
JOIN pizzas 
ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details 
ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.name
ORDER BY quantity DESC
LIMIT 5;

-- retrieve the total number of orders placed.
select count(order_id) as total_orders from orders;

SELECT pizza_types.category, 
       SUM(order_details.quantity) AS quantity
FROM pizza_types
JOIN pizzas 
     ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details 
     ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.category
ORDER BY quantity DESC;

SELECT HOUR(time) AS hour, 
       COUNT(order_id) AS order_count
FROM orders
GROUP BY HOUR(time)
ORDER BY hour;

SELECT ROUND(AVG(quantity),0) AS avg_pizza_ordered_per_day
FROM (
     SELECT orders.date,
            SUM(order_details.quantity) AS quantity
     FROM orders
     JOIN order_details
          ON orders.order_id = order_details.order_id
     GROUP BY orders.date
) AS order_quantity;

SELECT pizza_types.name, 
       SUM(order_details.quantity * pizzas.price) AS revenue
FROM pizza_types
JOIN pizzas 
     ON pizzas.pizza_type_id = pizza_types.pizza_type_id
JOIN order_details 
     ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.name
ORDER BY revenue DESC
LIMIT 3;

SELECT pizza_types.category,
       SUM(order_details.quantity * pizzas.price) AS revenue
FROM pizza_types
JOIN pizzas 
     ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details 
     ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.category
ORDER BY revenue DESC;

SELECT date AS order_date,
       SUM(revenue) OVER(ORDER BY date) AS cum_revenue
FROM (
    SELECT orders.date,
           SUM(order_details.quantity * pizzas.price) AS revenue
    FROM order_details
    JOIN pizzas 
         ON order_details.pizza_id = pizzas.pizza_id
    JOIN orders 
         ON orders.order_id = order_details.order_id
    GROUP BY orders.date
) AS sales;

SELECT name, revenue
FROM (
    SELECT category, name, revenue,
           RANK() OVER(PARTITION BY category ORDER BY revenue DESC) AS rn
    FROM (
        SELECT pizza_types.category, pizza_types.name,
               SUM(order_details.quantity * pizzas.price) AS revenue
        FROM pizza_types
        JOIN pizzas 
             ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN order_details 
             ON order_details.pizza_id = pizzas.pizza_id
        GROUP BY pizza_types.category, pizza_types.name
    ) AS a
) AS b
WHERE rn <= 3;







 
