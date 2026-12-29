-- Practice: Aggregation with Joins: Business Reports  (07_SQL_Aggregation)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Revenue by category.
-- Solution:
SELECT p.category, SUM(i.quantity*i.unit_price) AS revenue FROM products p JOIN order_items i USING(product_id) JOIN orders o USING(order_id) WHERE o.status='Delivered' GROUP BY p.category ORDER BY revenue DESC;
-- Result:
-- category    | revenue
-- ------------+----------
-- Electronics | 237100.00
-- Furniture   | 76500.00
-- Stationery  | 5500.00

-- Problem 2: Orders per customer city.
-- Solution:
SELECT c.city, COUNT(*) AS orders_count FROM customers c JOIN orders o USING(customer_id) GROUP BY c.city ORDER BY orders_count DESC, c.city;
-- Result:
-- city      | orders_count
-- ----------+-------------
-- Bengaluru | 5
-- Chennai   | 3
-- Mumbai    | 2
-- Delhi     | 1
-- Hyderabad | 1

-- Problem 3: Average order value of delivered orders.
-- Solution:
SELECT ROUND(AVG(total),2) AS avg_order FROM (SELECT o.order_id, SUM(i.quantity*i.unit_price) AS total FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY o.order_id) t;
-- Result:
-- avg_order
-- ---------
-- 35455.56
