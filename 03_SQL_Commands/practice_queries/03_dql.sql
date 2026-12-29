-- Practice: DQL: SELECT  (03_SQL_Commands)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Names and cities of department 1.
-- Solution:
SELECT employee_name, city FROM employees WHERE department_id = 1 ORDER BY employee_name;
-- Result:
-- employee_name | city
-- --------------+----------
-- Anita Rao     | Bengaluru
-- Arjun Reddy   | Hyderabad
-- Rahul Sharma  | Bengaluru
-- Suresh Kumar  | Chennai
