USE project_orders;
SHOW TABLES;
SELECT TABLE_NAME
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'project_orders';
DESCRIBE aisles;
DESCRIBE departments;
DESCRIBE order_products_train;
DESCRIBE orders;
DESCRIBE products;