# Food Delivery Service Database

This repository contains SQL scripts and schema definitions for a food delivery service database. It includes sample data and exercises of varying difficulty that can be used to practice SQL queries.

## Contents

- `dump.sql` - Full database dump (schema and data) of the food delivery service.
- `easy*.sql` - Easy-level query exercises.
- `med*.sql` - Medium-level query exercises.
- `hard*.sql` - Hard-level query exercises.
- `description.pdf` - Coursework.

## Query Descriptions

### Easy Queries

- `easy1.sql`: Retrieves the top 5 most expensive menu items, showing their names and prices, ordered by price in descending order.
- `easy2.sql`: Lists active couriers who use bicycles or motorcycles, displaying their full names and vehicle types.
- `easy3.sql`: Calculates the average price for each menu item category, rounded to two decimal places, and orders the results by average price in descending order.
- `easy4.sql`: Counts the number of orders placed in each hour of the day and shows the top 5 hours with the highest order counts.

### Medium Queries

- `med1.sql`: Provides statistics for each restaurant, including the total number of delivered orders, average order amount, and total revenue, ordered by total revenue in descending order.
- `med2.sql`: Identifies menu items that have never been ordered, grouped by restaurant name and dish name.
- `med3.sql`: Lists orders placed after January 20, 2024, including customer name, courier name, restaurant name, order date, total amount, and status, ordered by order date in descending order.

### Hard Queries

- `hard1.sql`: Analyzes menu items (excluding desserts and drinks) that have generated at least $15 in revenue, showing restaurant name, dish name, category, total revenue, and total quantity ordered, ordered by total revenue in descending order.
- `hard2.sql`: Calculates statistics for courier vehicle types in January 2024, including total revenue, number of couriers, and average revenue per courier, ordered by average revenue in descending order.
- `hard3.sql`: Finds pairs of menu items that have been ordered together at least twice in delivered orders, showing the item names and the number of times they were ordered together, ordered by frequency in descending order.

## Usage

1. Import `dump.sql` to populate the database:
   ```sh
   psql -U postgres -f path_to_file
   ```
2. Run the exercise scripts using your preferred SQL client, or modify them for practice.


