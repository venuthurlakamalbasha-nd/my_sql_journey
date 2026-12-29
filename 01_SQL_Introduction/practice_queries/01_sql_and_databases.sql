-- Practice: SQL, Database, DBMS, RDBMS and MySQL  (01_SQL_Introduction)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Show all columns of the departments table.
-- Solution:
SELECT * FROM departments ORDER BY department_id;
-- Result:
-- department_id | department_name | location
-- --------------+-----------------+----------
-- 1             | Engineering     | Bengaluru
-- 2             | Data Analytics  | Hyderabad
-- 3             | Sales           | Mumbai
-- 4             | Human Resources | Chennai
-- 5             | Legal           | Delhi

-- Problem 2: Show only department names, alphabetically.
-- Solution:
SELECT department_name FROM departments ORDER BY department_name;
-- Result:
-- department_name
-- ---------------
-- Data Analytics
-- Engineering
-- Human Resources
-- Legal
-- Sales

-- Problem 3: Count the departments.
-- Solution:
SELECT COUNT(*) AS total_departments FROM departments;
-- Result:
-- total_departments
-- -----------------
-- 5
