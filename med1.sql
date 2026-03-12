SELECT 
    r.name AS restaurant_name,
    COUNT(o.order_id) AS total_orders,
    ROUND(AVG(o.total_amount), 2) AS avg_order_amount,
    SUM(o.total_amount) AS total_revenue
FROM restaurants r
LEFT JOIN orders o ON r.restaurant_id = o.restaurant_id
WHERE o.status = 'delivered' OR o.order_id IS NULL
GROUP BY r.restaurant_id, r.name
ORDER BY total_revenue DESC NULLS LAST;