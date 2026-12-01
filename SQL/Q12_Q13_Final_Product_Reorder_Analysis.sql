USE project_orders;
-- Q12 and Q13: Product Reorder Analysis
-- Q12: Identify the most reordered product in each department.
-- Q13: Identify products that have been reordered more than once.
-- Note: the inner join to the MySQL products table returned 36,615 rows, while
-- order_products_train holds 36,864 distinct products. The extra products were matched
-- from the clean Data/products.csv in Excel (XLOOKUP on product_id).
SELECT
    p.product_id,
    p.product_name,
    d.department_id,
    d.department,
    reorder_stats.total_purchase_records,
    reorder_stats.reorder_count,
    reorder_stats.reorder_rate
FROM
(
    SELECT
        product_id,
        COUNT(*) AS total_purchase_records,
        SUM(reordered) AS reorder_count,
        ROUND(AVG(reordered) * 100, 2) AS reorder_rate
    FROM order_products_train
    GROUP BY product_id
) AS reorder_stats
JOIN products p
    ON reorder_stats.product_id = p.product_id
JOIN departments d
    ON p.department_id = d.department_id
ORDER BY
    d.department_id,
    reorder_stats.reorder_rate DESC,
    reorder_stats.total_purchase_records DESC;
