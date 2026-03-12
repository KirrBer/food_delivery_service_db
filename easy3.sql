SELECT category, ROUND(AVG(price), 2) as average_price
FROM menu_items
GROUP BY category
ORDER BY AVG(price) DESC;