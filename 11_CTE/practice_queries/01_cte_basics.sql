-- Practice: Introduction, WITH Clause and Simple CTE  (11_CTE)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: CTE of delivered orders, then count.
-- Solution:
WITH d AS (SELECT * FROM orders WHERE status='Delivered') SELECT COUNT(*) AS delivered FROM d;
-- Result:
-- delivered
-- ---------
-- 9

-- Problem 2: CTE of students above 20.
-- Solution:
WITH s AS (SELECT student_name, age FROM students WHERE age>20) SELECT * FROM s ORDER BY age DESC, student_name;
-- Result:
-- student_name | age
-- -------------+----
-- Eshan        | 23
-- Charan       | 22
-- Aarav        | 21
-- Deepika      | 21

-- Problem 3: CTE of out-of-stock products.
-- Solution:
WITH o AS (SELECT product_name FROM products WHERE stock=0) SELECT * FROM o;
-- Result:
-- product_name
-- ------------
-- Pen Pack
