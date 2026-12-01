USE project_orders;
-- Q17: Calculate Average Reorder Rate per Aisle
SELECT
    a.aisle_id,
    a.aisle,
    ROUND(AVG(op.reordered) * 100, 2) AS avg_reorder_rate
FROM order_products_train op
JOIN products p
    ON op.product_id = p.product_id
JOIN aisles a
    ON p.aisle_id = a.aisle_id
GROUP BY a.aisle_id, a.aisle
ORDER BY avg_reorder_rate DESC;