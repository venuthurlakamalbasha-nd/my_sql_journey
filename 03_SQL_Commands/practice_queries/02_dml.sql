-- Practice: DML: INSERT, UPDATE, DELETE  (03_SQL_Commands)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Copy departments to demo_dept, rename 'Sales' to 'Sales and Marketing', show it, drop.
-- Solution:
DROP TABLE IF EXISTS demo_dept;
CREATE TABLE demo_dept AS SELECT * FROM departments;
UPDATE demo_dept SET department_name='Sales and Marketing' WHERE department_id=3;
SELECT * FROM demo_dept ORDER BY department_id;
DROP TABLE demo_dept;
-- Result:
-- department_id | department_name     | location
-- --------------+---------------------+----------
-- 1             | Engineering         | Bengaluru
-- 2             | Data Analytics      | Hyderabad
-- 3             | Sales and Marketing | Mumbai
-- 4             | Human Resources     | Chennai
-- 5             | Legal               | Delhi
