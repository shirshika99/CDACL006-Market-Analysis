USE project_orders;
-- Q13: Products Reordered More Than Once (reorder_count > 1)
-- The direct aggregation query timed out on the supplied server, so the final report
-- was prepared from the product-level export (Q12_Q13_Final_Product_Reorder_Analysis.sql):
-- names/departments matched from Data/products.csv, then filtered to reorder_count > 1
-- in Excel (20,085 products).
--
-- Equivalent query logic (documented, not re-run):
SELECT
    p.product_id,
    p.product_name,
    SUM(op.reordered) AS reorder_count
FROM order_products_train op
JOIN products p
    ON op.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_name
HAVING SUM(op.reordered) > 1
ORDER BY reorder_count DESC;
