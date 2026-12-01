-- Q10: Number of unique users in each department
SELECT
    d.department_id,
    d.department,
    COUNT(DISTINCT o.user_id) AS total_users
FROM orders o
JOIN order_products_train op
    ON o.order_id = op.order_id
JOIN products p
    ON op.product_id = p.product_id
JOIN departments d
    ON p.department_id = d.department_id
GROUP BY
    d.department_id,
    d.department
ORDER BY total_users DESC;