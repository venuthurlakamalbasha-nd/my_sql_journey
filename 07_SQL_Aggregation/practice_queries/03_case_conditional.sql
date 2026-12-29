-- Practice: CASE WHEN, COUNT and SUM with Conditions  (07_SQL_Aggregation)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Pass/fail count of graded enrollments (pass >= 50).
-- Solution:
SELECT SUM(marks>=50) AS passed, SUM(marks<50) AS failed FROM enrollments;
-- Result:
-- passed | failed
-- -------+-------
-- 10     | 1

-- Problem 2: Delivered orders per customer.
-- Solution:
SELECT customer_id, SUM(CASE WHEN status='Delivered' THEN 1 ELSE 0 END) AS delivered FROM orders GROUP BY customer_id ORDER BY customer_id;
-- Result:
-- customer_id | delivered
-- ------------+----------
-- 1           | 3
-- 2           | 2
-- 3           | 1
-- 4           | 0
-- 5           | 2
-- 6           | 1
-- 7           | 0

-- Problem 3: Label products as In stock or Out.
-- Solution:
SELECT product_name, CASE WHEN stock>0 THEN 'In stock' ELSE 'Out' END AS availability FROM products ORDER BY product_id;
-- Result:
-- product_name | availability
-- -------------+-------------
-- Laptop       | In stock
-- Mouse        | In stock
-- Keyboard     | In stock
-- Office Chair | In stock
-- Desk         | In stock
-- Notebook     | In stock
-- Pen Pack     | Out
-- Monitor      | In stock
