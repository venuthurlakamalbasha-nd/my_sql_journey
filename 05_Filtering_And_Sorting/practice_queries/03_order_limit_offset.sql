-- Practice: ORDER BY, ASC, DESC, LIMIT and OFFSET  (05_Filtering_And_Sorting)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Most recently hired employee.
-- Solution:
SELECT employee_name, hire_date FROM employees ORDER BY hire_date DESC LIMIT 1;
-- Result:
-- employee_name | hire_date
-- --------------+-----------
-- Neha Gupta    | 2024-07-01

-- Problem 2: Second highest salary row.
-- Solution:
SELECT employee_name, salary FROM employees ORDER BY salary DESC, employee_id LIMIT 1 OFFSET 1;
-- Result:
-- employee_name | salary
-- --------------+---------
-- Vikram Singh  | 90000.00

-- Problem 3: Three earliest hires.
-- Solution:
SELECT employee_name FROM employees ORDER BY hire_date LIMIT 3;
-- Result:
-- employee_name
-- -------------
-- Anita Rao
-- Vikram Singh
-- Rahul Sharma
