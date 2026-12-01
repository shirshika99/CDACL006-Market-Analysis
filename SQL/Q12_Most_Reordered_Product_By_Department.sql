USE project_orders;
-- Q12: Most Reordered Product in Each Department
-- "Most reordered" = highest reorder_count (SUM of the reordered flag) within each department.
-- Ranking by reorder_rate would be misleading: many tiny products reach 100%.
--
-- Method used for the final report:
--   1. The product-level aggregation below (Q12_Q13_Final_Product_Reorder_Analysis.sql)
--      was exported: 36,864 products with purchase records, reorder_count and reorder_rate.
--   2. Product names and department IDs were matched from the clean Data/products.csv
--      (the MySQL products table is missing some product IDs, e.g. 25890).
--   3. In Excel the product with the highest reorder_count per department was kept (21 rows).
--
-- The direct query below is the equivalent logic, but it joins the MySQL products table,
-- so it can miss products absent from that table, and it timed out on the supplied server.
SELECT
    p.product_id,
    p.product_name,
    d.department_id,
    d.department,
    COUNT(*) AS total_purchase_records,
    SUM(op.reordered) AS reorder_count,
    ROUND(AVG(op.reordered) * 100, 2) AS reorder_rate
FROM order_products_train op
JOIN products p
    ON op.product_id = p.product_id
JOIN departments d
    ON p.department_id = d.department_id
GROUP BY
    p.product_id,
    p.product_name,
    d.department_id,
    d.department
ORDER BY
    d.department_id,
    reorder_count DESC,
    total_purchase_records DESC;
