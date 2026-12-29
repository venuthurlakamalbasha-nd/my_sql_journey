-- Practice: Classic Problems: Nth Highest Salary and Duplicates  (09_SQL_Subqueries)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Second lowest salary.
-- Solution:
SELECT MIN(salary) AS s FROM employees WHERE salary > (SELECT MIN(salary) FROM employees);
-- Result:
-- s
-- --------
-- 55000.00

-- Problem 2: Salaries shared by more than one person, with names.
-- Solution:
SELECT employee_name, salary FROM employees WHERE salary IN (SELECT salary FROM employees GROUP BY salary HAVING COUNT(*)>1) ORDER BY salary, employee_id;
-- Result:
-- employee_name | salary
-- --------------+---------
-- Sneha Iyer    | 55000.00
-- Farhan Ali    | 55000.00
-- Rahul Sharma  | 85000.00
-- Arjun Reddy   | 85000.00
