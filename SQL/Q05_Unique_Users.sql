USE project_orders;
-- Q5: Number of unique users who placed orders
SELECT
    COUNT(DISTINCT user_id) AS unique_users
FROM orders;