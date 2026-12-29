-- Practice: Correlated Subqueries, EXISTS and NOT EXISTS  (09_SQL_Subqueries)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Products priced above their category average.
-- Solution:
SELECT product_name, category FROM products p WHERE price > (SELECT AVG(price) FROM products q WHERE q.category=p.category) ORDER BY product_id;
-- Result:
-- product_name | category
-- -------------+------------
-- Laptop       | Electronics
-- Desk         | Furniture
-- Pen Pack     | Stationery

-- Problem 2: Customers with a cancelled order.
-- Solution:
SELECT customer_name FROM customers c WHERE EXISTS (SELECT 1 FROM orders o WHERE o.customer_id=c.customer_id AND o.status='Cancelled');
-- Result:
-- customer_name
-- -------------
-- Deepak Jain
