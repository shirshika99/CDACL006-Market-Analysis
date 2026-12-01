-- Q4: Top 10 Products with Highest Reorder Rates
-- Note: 4,000+ products have a 100% rate, so the ranking is decided by purchase volume.
-- Several products tie at 10 records; LIMIT 10 keeps an arbitrary 10 of the tied rows.
SELECT r.product_id, p.product_name, r.total_orders, r.reorder_count, r.reorder_rate_percentage
FROM
(
    SELECT
        product_id,
        COUNT(*) AS total_orders,
        SUM(reordered) AS reorder_count,
        ROUND(AVG(reordered) * 100, 2) AS reorder_rate_percentage
    FROM order_products_train
    GROUP BY product_id
    ORDER BY
        reorder_rate_percentage DESC,
        total_orders DESC
    LIMIT 10
) r
JOIN products p
    ON r.product_id = p.product_id
ORDER BY
    r.reorder_rate_percentage DESC,
    r.total_orders DESC;
