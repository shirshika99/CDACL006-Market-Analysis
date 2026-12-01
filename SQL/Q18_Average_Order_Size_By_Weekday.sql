USE project_orders;
-- Q18: Calculate Average Order Size by Weekday
SELECT
    o.order_dow,
    ROUND(AVG(order_summary.product_count), 2) AS avg_order_size
FROM orders o
JOIN (
    SELECT
        order_id,
        COUNT(*) AS product_count
    FROM order_products_train
    GROUP BY order_id
) AS order_summary
    ON o.order_id = order_summary.order_id
GROUP BY o.order_dow
ORDER BY o.order_dow;