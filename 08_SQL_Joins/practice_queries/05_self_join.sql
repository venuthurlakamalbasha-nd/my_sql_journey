-- Practice: SELF JOIN  (08_SQL_Joins)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Number of direct reports per manager.
-- Solution:
SELECT m.employee_name, COUNT(*) AS reports FROM employees e JOIN employees m ON m.employee_id=e.manager_id GROUP BY m.employee_id, m.employee_name ORDER BY reports DESC, m.employee_id;
-- Result:
-- employee_name | reports
-- --------------+--------
-- Anita Rao     | 5
-- Rahul Sharma  | 2
-- Kamal Basha   | 2
-- Vikram Singh  | 2

-- Problem 2: Staff hired before their manager.
-- Solution:
SELECT e.employee_name FROM employees e JOIN employees m ON m.employee_id=e.manager_id WHERE e.hire_date<m.hire_date ORDER BY e.employee_id;
-- Result:
-- employee_name
-- -------------
-- Priya Nair
