SELECT
    order_dow,
    COUNT(*) AS total_orders
FROM orders
WHERE eval_set = 'prior'
GROUP BY order_dow
ORDER BY total_orders DESC;