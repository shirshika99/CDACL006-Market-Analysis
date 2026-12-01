USE project_orders;
-- Q20: Calculate Product Counts by Aisle and Department
SELECT
    d.department_id,
    d.department,
    a.aisle_id,
    a.aisle,
    COUNT(DISTINCT p.product_id) AS total_products
FROM products p
JOIN aisles a
    ON p.aisle_id = a.aisle_id
JOIN departments d
    ON p.department_id = d.department_id
GROUP BY
    d.department_id,
    d.department,
    a.aisle_id,
    a.aisle
ORDER BY
    d.department_id,
    a.aisle_id;