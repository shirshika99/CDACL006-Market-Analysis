USE project_orders;

SELECT
    eval_set,
    COUNT(*) AS total_orders
FROM orders
GROUP BY eval_set;