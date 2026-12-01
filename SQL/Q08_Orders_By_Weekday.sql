USE project_orders;
-- Q8: Order volume by day of the week
SELECT order_dow, COUNT(order_id) AS total_orders
FROM orders
GROUP BY order_dow
ORDER BY total_orders DESC;
