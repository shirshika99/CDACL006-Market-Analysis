-- Five-table join preview (orders, order_products_train, products, aisles, departments)
USE project_orders;

SELECT
    o.order_id,
    o.user_id,
    p.product_id,
    p.product_name,
    a.aisle,
    d.department,
    op.add_to_cart_order,
    op.reordered
FROM orders o
JOIN order_products_train op
    ON o.order_id = op.order_id
JOIN products p
    ON op.product_id = p.product_id
LEFT JOIN aisles a
    ON p.aisle_id = a.aisle_id
LEFT JOIN departments d
    ON p.department_id = d.department_id
LIMIT 10;