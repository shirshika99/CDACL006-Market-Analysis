SELECT
    reordered,
    COUNT(*) AS total_products
FROM order_products_train
GROUP BY reordered;