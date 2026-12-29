-- Practice: GROUP BY (one and many columns) and Multiple Aggregates  (07_SQL_Aggregation)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Employees per city.
-- Solution:
SELECT city, COUNT(*) AS n FROM employees GROUP BY city ORDER BY n DESC, city;
-- Result:
-- city      | n
-- ----------+--
-- Bengaluru | 3
-- Chennai   | 2
-- Hyderabad | 2
-- Mumbai    | 2
-- NULL      | 1
-- Anantapur | 1
-- Delhi     | 1

-- Problem 2: Total salary per department.
-- Solution:
SELECT department_id, SUM(salary) AS total FROM employees GROUP BY department_id ORDER BY total DESC;
-- Result:
-- department_id | total
-- --------------+----------
-- 1             | 368000.00
-- 2             | 207000.00
-- 3             | 200000.00
-- 4             | 60000.00
-- NULL          | 50000.00

-- Problem 3: Products per category.
-- Solution:
SELECT category, COUNT(*) AS n FROM products GROUP BY category ORDER BY category;
-- Result:
-- category    | n
-- ------------+--
-- Electronics | 4
-- Furniture   | 2
-- Stationery  | 2
