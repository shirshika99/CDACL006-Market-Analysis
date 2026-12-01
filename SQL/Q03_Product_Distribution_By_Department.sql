USE project_orders;
-- Q3: Distribution of products across departments
SELECT
    d.department_id,
    d.department,
    COUNT(DISTINCT p.product_id) AS total_products
FROM departments d
LEFT JOIN products p
    ON d.department_id = p.department_id
GROUP BY
    d.department_id,
    d.department
ORDER BY total_products DESC;