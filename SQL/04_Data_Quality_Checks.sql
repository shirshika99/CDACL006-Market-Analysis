SELECT
    COUNT(*) AS total_orders,
    SUM(user_id IS NULL) AS missing_user_id,
    SUM(order_number IS NULL) AS missing_order_number,
    SUM(order_dow IS NULL) AS missing_order_day,
    SUM(order_hour_of_day IS NULL) AS missing_order_hour,
    SUM(days_since_prior_order IS NULL) AS missing_days_since_prior
FROM orders;