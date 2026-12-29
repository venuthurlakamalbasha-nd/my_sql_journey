-- Practice: HAVING and WHERE vs HAVING  (07_SQL_Aggregation)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Departments whose total salary exceeds 200000.
-- Solution:
SELECT department_id, SUM(salary) AS total FROM employees GROUP BY department_id HAVING SUM(salary)>200000 ORDER BY department_id;
-- Result:
-- department_id | total
-- --------------+----------
-- 1             | 368000.00
-- 2             | 207000.00

-- Problem 2: Customers with more than one order.
-- Solution:
SELECT customer_id, COUNT(*) AS n FROM orders GROUP BY customer_id HAVING COUNT(*)>1 ORDER BY customer_id;
-- Result:
-- customer_id | n
-- ------------+--
-- 1           | 3
-- 2           | 2
-- 3           | 2
-- 5           | 2

-- Problem 3: Duplicate salaries.
-- Solution:
SELECT salary, COUNT(*) AS n FROM employees GROUP BY salary HAVING COUNT(*)>1 ORDER BY salary;
-- Result:
-- salary   | n
-- ---------+--
-- 55000.00 | 2
-- 85000.00 | 2
