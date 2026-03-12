SELECT 
    o.order_id,
    CONCAT(cus.first_name, ' ', cus.last_name) AS customer_name,
	CONCAT(cour.first_name, ' ', cour.last_name) AS courier_name,
    r.name AS restaurant_name,
    o.order_date,
    o.total_amount,
    o.status
FROM orders o
JOIN customers cus ON o.customer_id = cus.customer_id
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
JOIN couriers cour ON o.courier_id = cour.courier_id
WHERE o.order_date >= '2024-01-20'
ORDER BY o.order_date DESC;