USE project_orders;
-- Q14: Average Products Added to Cart per Order
SELECT
    ROUND(AVG(product_count), 2) AS avg_products_added_per_order
FROM (
    SELECT
        order_id,
        COUNT(*) AS product_count
    FROM order_products_train
    GROUP BY order_id
) AS order_summary;