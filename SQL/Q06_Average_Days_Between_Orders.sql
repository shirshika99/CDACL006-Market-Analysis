-- Q6. Average number of days between orders for each user
SELECT
    user_id,
    ROUND(AVG(days_since_prior_order), 2) AS avg_days
FROM orders
WHERE days_since_prior_order IS NOT NULL
GROUP BY user_id
ORDER BY avg_days DESC;