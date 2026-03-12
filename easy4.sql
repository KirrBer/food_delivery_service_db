SELECT 
	CONCAT(EXTRACT(HOUR FROM order_date),'-',EXTRACT(HOUR FROM order_date)+1) as time,
	COUNT(order_id) as count_of_orders
FROM orders
GROUP BY time
ORDER BY count_of_orders DESC
LIMIT 5;