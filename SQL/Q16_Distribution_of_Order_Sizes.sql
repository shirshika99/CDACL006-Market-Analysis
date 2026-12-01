USE project_orders;
-- Q16: Distribution of Order Sizes
SELECT
    product_count AS order_size,
    COUNT(*) AS number_of_orders
FROM (
    SELECT
        order_id,
        COUNT(*) AS product_count
    FROM order_products_train
    GROUP BY order_id
) AS order_summary
GROUP BY product_count
ORDER BY product_count;