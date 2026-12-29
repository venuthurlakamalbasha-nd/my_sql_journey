-- Practice: Single-row, Multiple-row, Single-column and Multiple-column Subqueries  (09_SQL_Subqueries)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Products above average price.
-- Solution:
SELECT product_name FROM products WHERE price > (SELECT AVG(price) FROM products) ORDER BY product_id;
-- Result:
-- product_name
-- ------------
-- Laptop
-- Desk
-- Monitor

-- Problem 2: Students enrolled in Statistics.
-- Solution:
SELECT student_name FROM students WHERE student_id IN (SELECT student_id FROM enrollments WHERE course_id=3) ORDER BY student_id;
-- Result:
-- student_name
-- ------------
-- Bhavya
-- Charan
-- Eshan

-- Problem 3: Latest order.
-- Solution:
SELECT order_id, order_date FROM orders WHERE order_date=(SELECT MAX(order_date) FROM orders);
-- Result:
-- order_id | order_date
-- ---------+-----------
-- 1012     | 2025-06-27
