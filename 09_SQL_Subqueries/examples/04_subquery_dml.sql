-- Subqueries with INSERT, UPDATE and DELETE  (09_SQL_Subqueries)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
SET SQL_SAFE_UPDATES = 0;  -- MySQL Workbench blocks some demo UPDATE/DELETE statements otherwise

-- ==================================================
-- Program 13: INSERT with subquery
-- Topic: Subqueries with INSERT, UPDATE and DELETE
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To change data based on other data.

-- Syntax:
-- INSERT INTO t2 SELECT ... FROM t1 WHERE ...;
-- UPDATE t SET col=(SELECT ...) WHERE id IN (SELECT ...);

-- Query:
DROP TABLE IF EXISTS demo_emp;
CREATE TABLE demo_emp AS SELECT employee_id, employee_name, department_id, salary FROM employees WHERE 1=0;
INSERT INTO demo_emp SELECT employee_id, employee_name, department_id, salary FROM employees WHERE department_id IN (SELECT department_id FROM departments WHERE location IN ('Bengaluru','Mumbai'));
SELECT * FROM demo_emp ORDER BY employee_id;

-- Expected Output:
-- employee_id | employee_name | department_id | salary
-- ------------+---------------+---------------+----------
-- 1           | Anita Rao     | 1             | 120000.00
-- 2           | Rahul Sharma  | 1             | 85000.00
-- 5           | Vikram Singh  | 3             | 90000.00
-- 6           | Sneha Iyer    | 3             | 55000.00
-- 7           | Arjun Reddy   | 1             | 85000.00
-- 9           | Farhan Ali    | 3             | 55000.00
-- 11          | Suresh Kumar  | 1             | 78000.00
--

-- Explanation:
-- Copies selected employees.

-- ==================================================
-- Program 14: UPDATE with subquery
-- Topic: Subqueries with INSERT, UPDATE and DELETE
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To change data based on other data.

-- Syntax:
-- INSERT INTO t2 SELECT ... FROM t1 WHERE ...;
-- UPDATE t SET col=(SELECT ...) WHERE id IN (SELECT ...);

-- Query:
UPDATE demo_emp SET salary = salary+5000 WHERE salary < (SELECT avg_sal FROM (SELECT AVG(salary) AS avg_sal FROM demo_emp) t);
SELECT * FROM demo_emp ORDER BY employee_id;

-- Expected Output:
-- employee_id | employee_name | department_id | salary
-- ------------+---------------+---------------+----------
-- 1           | Anita Rao     | 1             | 120000.00
-- 2           | Rahul Sharma  | 1             | 85000.00
-- 5           | Vikram Singh  | 3             | 90000.00
-- 6           | Sneha Iyer    | 3             | 60000.00
-- 7           | Arjun Reddy   | 1             | 85000.00
-- 9           | Farhan Ali    | 3             | 60000.00
-- 11          | Suresh Kumar  | 1             | 83000.00
--

-- Explanation:
-- The derived table avoids error 1093. (Run the previous program first.)

-- ==================================================
-- Program 15: DELETE with subquery
-- Topic: Subqueries with INSERT, UPDATE and DELETE
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To change data based on other data.

-- Syntax:
-- INSERT INTO t2 SELECT ... FROM t1 WHERE ...;
-- UPDATE t SET col=(SELECT ...) WHERE id IN (SELECT ...);

-- Query:
DELETE FROM demo_emp WHERE department_id = (SELECT department_id FROM departments WHERE department_name='Sales');
SELECT COUNT(*) AS remaining FROM demo_emp;
DROP TABLE demo_emp;

-- Expected Output:
-- remaining
-- ---------
-- 4
--

-- Explanation:
-- Removes one department's rows.
