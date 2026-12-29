-- Practice: INNER JOIN  (08_SQL_Joins)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Orders with customer names (first five).
-- Solution:
SELECT o.order_id, c.customer_name FROM orders o JOIN customers c USING(customer_id) ORDER BY o.order_id LIMIT 5;
-- Result:
-- order_id | customer_name
-- ---------+--------------
-- 1001     | Asha Traders
-- 1002     | Bharat Stores
-- 1003     | Chitra Mart
-- 1004     | Asha Traders
-- 1005     | Deepak Jain

-- Problem 2: Order items with product names for order 1001.
-- Solution:
SELECT p.product_name, i.quantity FROM order_items i JOIN products p USING(product_id) WHERE i.order_id=1001 ORDER BY p.product_name;
-- Result:
-- product_name | quantity
-- -------------+---------
-- Laptop       | 1
-- Mouse        | 2

-- Problem 3: Enrollments with student and marks above 85.
-- Solution:
SELECT s.student_name, e.marks FROM enrollments e JOIN students s USING(student_id) WHERE e.marks>85 ORDER BY e.marks DESC;
-- Result:
-- student_name | marks
-- -------------+------
-- Bhavya       | 95
-- Charan       | 91
-- Aarav        | 88
-- Deepika      | 88
