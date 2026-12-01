USE project_orders;
-- Q19: Identify Top 10 Users by Number of Orders
SELECT
    user_id,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY user_id
ORDER BY total_orders DESC
LIMIT 10;