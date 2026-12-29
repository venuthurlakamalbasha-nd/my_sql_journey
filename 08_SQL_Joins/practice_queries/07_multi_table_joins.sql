-- Practice: Joining Three or More Tables, with Conditions and Aggregates  (08_SQL_Joins)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Which customers bought a Laptop.
-- Solution:
SELECT DISTINCT c.customer_name FROM customers c JOIN orders o USING(customer_id) JOIN order_items i USING(order_id) JOIN products p USING(product_id) WHERE p.product_name='Laptop' ORDER BY c.customer_name;
-- Result:
-- customer_name
-- -------------
-- Asha Traders
-- Esha Retail

-- Problem 2: Course-wise average marks.
-- Solution:
SELECT c.course_name, ROUND(AVG(e.marks),2) AS avg_marks FROM courses c JOIN enrollments e USING(course_id) GROUP BY c.course_id, c.course_name ORDER BY c.course_id;
-- Result:
-- course_name        | avg_marks
-- -------------------+----------
-- SQL Fundamentals   | 82.00
-- Python Programming | 84.00
-- Statistics         | 67.00

-- Problem 3: Distinct categories bought per customer.
-- Solution:
SELECT c.customer_name, COUNT(DISTINCT p.category) AS categories FROM customers c JOIN orders o USING(customer_id) JOIN order_items i USING(order_id) JOIN products p USING(product_id) GROUP BY c.customer_id, c.customer_name ORDER BY c.customer_id;
-- Result:
-- customer_name | categories
-- --------------+-----------
-- Asha Traders  | 1
-- Bharat Stores | 2
-- Chitra Mart   | 1
-- Deepak Jain   | 1
-- Esha Retail   | 2
-- Ganesh Rao    | 1
-- Harini S      | 1
