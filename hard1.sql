SELECT
	r.name AS restaurant_name,
	mi.name AS dish_name,
	mi.category AS dish_category,
	SUM(oi.unit_price*quantity) AS total_revenue,
	SUM(oi.quantity) as count_of_orders
FROM order_items oi
JOIN menu_items mi ON oi.item_id = mi.item_id
JOIN restaurants r ON mi.restaurant_id = r.restaurant_id
WHERE mi.category != 'Dessert' AND mi.category != 'Drink'
GROUP BY mi.name, r.name, mi.category
HAVING SUM(oi.unit_price*quantity) >= 15
ORDER BY total_revenue DESC;