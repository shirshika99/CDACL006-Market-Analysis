-- Q11: Average number of products per order
SELECT
    ROUND(AVG(product_count), 2) AS avg_products_per_order
FROM
(
    SELECT
        order_id,
        COUNT(*) AS product_count
    FROM order_products_train
    GROUP BY order_id
) AS order_summary;