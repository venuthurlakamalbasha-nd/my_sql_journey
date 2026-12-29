-- Practice: Aggregate Functions: COUNT, SUM, AVG, MIN, MAX  (06_SQL_Functions)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Total stock units.
-- Solution:
SELECT SUM(stock) AS units FROM products;
-- Result:
-- units
-- -----
-- 900

-- Problem 2: Average marks in course 1.
-- Solution:
SELECT ROUND(AVG(marks),2) AS avg_marks FROM enrollments WHERE course_id=1;
-- Result:
-- avg_marks
-- ---------
-- 82.00

-- Problem 3: Cheapest and costliest product price.
-- Solution:
SELECT MIN(price) AS low, MAX(price) AS high FROM products;
-- Result:
-- low   | high
-- ------+---------
-- 80.00 | 55000.00
