WITH order_combinations AS (
    SELECT 
        oi1.order_id,
        oi1.item_id AS item1_id,
        mi1.name AS item1_name,
        oi2.item_id AS item2_id,
        mi2.name AS item2_name
    FROM order_items oi1
    JOIN order_items oi2 ON oi1.order_id = oi2.order_id AND oi1.item_id < oi2.item_id
    JOIN menu_items mi1 ON oi1.item_id = mi1.item_id
    JOIN menu_items mi2 ON oi2.item_id = mi2.item_id
    JOIN orders o ON oi1.order_id = o.order_id
    WHERE o.status = 'delivered'
),
combination_counts AS (
    SELECT 
        item1_id,
        item1_name,
        item2_id,
        item2_name,
        COUNT(*) AS times_ordered_together
    FROM order_combinations
    GROUP BY item1_id, item1_name, item2_id, item2_name
)
SELECT 
    item1_name,
    item2_name,
    times_ordered_together
FROM combination_counts
WHERE times_ordered_together >= 2
ORDER BY times_ordered_together DESC;