USE project_orders;
-- Q1: Top 10 aisles with the highest number of products
SELECT
    a.aisle_id,
    a.aisle,
    COUNT(DISTINCT p.product_id) AS total_products
FROM aisles a
JOIN products p
    ON a.aisle_id = p.aisle_id
GROUP BY
    a.aisle_id,
    a.aisle
ORDER BY total_products DESC
LIMIT 10;