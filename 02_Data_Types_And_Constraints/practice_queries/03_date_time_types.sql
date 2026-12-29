-- Practice: Date and Time Types: DATE, TIME, DATETIME, TIMESTAMP  (02_Data_Types_And_Constraints)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Employees hired before 2021.
-- Solution:
SELECT employee_name, hire_date FROM employees WHERE hire_date < '2021-01-01' ORDER BY hire_date;
-- Result:
-- employee_name | hire_date
-- --------------+-----------
-- Anita Rao     | 2019-03-15
-- Vikram Singh  | 2020-05-25
