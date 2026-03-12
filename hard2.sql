WITH couriers_stats AS (
	SELECT
		vehicle_type,
		c.courier_id,
		SUM(total_amount) AS revenue
	FROM couriers c
	LEFT JOIN orders o ON c.courier_id = o.courier_id
	WHERE DATE_TRUNC('DAY', o.order_date) BETWEEN '2024-01-01' AND '2024-01-31'
	GROUP BY c.courier_id
)
SELECT
	cs.vehicle_type,
	SUM(revenue) AS total_revenue,
	COUNT(courier_id) AS count,
	ROUND(SUM(revenue) / COUNT(courier_id), 2) AS avg
FROM couriers_stats cs
GROUP BY cs.vehicle_type
ORDER BY avg DESC;