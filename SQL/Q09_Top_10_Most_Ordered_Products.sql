-- Q9: Top 10 most ordered products
SELECT p.product_id, p.product_name, op.total_orders
FROM
(
    SELECT
        product_id,
        COUNT(*) AS total_orders
    FROM order_products_train
    GROUP BY product_id
) op
JOIN products p
    ON op.product_id = p.product_id
ORDER BY op.total_orders DESC
LIMIT 10;