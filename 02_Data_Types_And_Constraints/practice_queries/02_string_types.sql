-- Practice: Text Types: CHAR, VARCHAR, TEXT  (02_Data_Types_And_Constraints)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Find the longest employee name.
-- Solution:
SELECT employee_name, CHAR_LENGTH(employee_name) AS len FROM employees ORDER BY len DESC, employee_name LIMIT 1;
-- Result:
-- employee_name | len
-- --------------+----
-- Rahul Sharma  | 12
