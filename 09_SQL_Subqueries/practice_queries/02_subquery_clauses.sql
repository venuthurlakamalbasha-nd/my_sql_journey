-- Practice: Subqueries in SELECT, FROM, WHERE and Nested Subqueries  (09_SQL_Subqueries)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Each employee with company average.
-- Solution:
SELECT employee_name, salary, (SELECT ROUND(AVG(salary),2) FROM employees) AS company_avg FROM employees ORDER BY employee_id;
-- Result:
-- employee_name | salary    | company_avg
-- --------------+-----------+------------
-- Anita Rao     | 120000.00 | 73750.00
-- Rahul Sharma  | 85000.00  | 73750.00
-- Kamal Basha   | 70000.00  | 73750.00
-- Priya Nair    | 65000.00  | 73750.00
-- Vikram Singh  | 90000.00  | 73750.00
-- Sneha Iyer    | 55000.00  | 73750.00
-- Arjun Reddy   | 85000.00  | 73750.00
-- Meera Das     | 60000.00  | 73750.00
-- Farhan Ali    | 55000.00  | 73750.00
-- Divya Menon   | 72000.00  | 73750.00
-- Suresh Kumar  | 78000.00  | 73750.00
-- Neha Gupta    | 50000.00  | 73750.00

-- Problem 2: Highest department payroll.
-- Solution:
SELECT MAX(total) AS max_payroll FROM (SELECT department_id, SUM(salary) AS total FROM employees GROUP BY department_id) t;
-- Result:
-- max_payroll
-- -----------
-- 368000.00
