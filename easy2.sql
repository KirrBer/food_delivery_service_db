SELECT CONCAT(first_name, ' ', last_name) AS name, vehicle_type
FROM couriers
WHERE is_active=true and (vehicle_type='Bicycle' or vehicle_type='Motorcycle');