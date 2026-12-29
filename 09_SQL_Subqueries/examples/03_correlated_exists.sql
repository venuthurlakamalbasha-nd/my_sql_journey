-- Correlated Subqueries, EXISTS and NOT EXISTS  (09_SQL_Subqueries)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 09: Above own department average
-- Topic: Correlated Subqueries, EXISTS and NOT EXISTS
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To compare a row with its own group.

-- Syntax:
-- SELECT ... FROM t a WHERE a.x > (SELECT AVG(x) FROM t b WHERE b.g = a.g);

-- Query:
SELECT e.employee_name, e.department_id, e.salary FROM employees e WHERE e.salary > (SELECT AVG(x.salary) FROM employees x WHERE x.department_id=e.department_id) ORDER BY e.department_id, e.employee_id;

-- Expected Output:
-- employee_name | department_id | salary
-- --------------+---------------+----------
-- Anita Rao     | 1             | 120000.00
-- Kamal Basha   | 2             | 70000.00
-- Divya Menon   | 2             | 72000.00
-- Vikram Singh  | 3             | 90000.00
--

-- Explanation:
-- Each row is compared with its department.

-- ==================================================
-- Program 10: Departments without employees
-- Topic: Correlated Subqueries, EXISTS and NOT EXISTS
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To compare a row with its own group.

-- Syntax:
-- SELECT ... FROM t a WHERE a.x > (SELECT AVG(x) FROM t b WHERE b.g = a.g);

-- Query:
SELECT d.department_name FROM departments d WHERE NOT EXISTS (SELECT 1 FROM employees e WHERE e.department_id=d.department_id);

-- Expected Output:
-- department_name
-- ---------------
-- Legal
--

-- Explanation:
-- Returns Legal.

-- ==================================================
-- Program 11: The NOT IN trap
-- Topic: Correlated Subqueries, EXISTS and NOT EXISTS
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To compare a row with its own group.

-- Syntax:
-- SELECT ... FROM t a WHERE a.x > (SELECT AVG(x) FROM t b WHERE b.g = a.g);

-- Query:
SELECT department_name FROM departments WHERE department_id NOT IN (SELECT department_id FROM employees);

-- Expected Output:
-- (empty result set - 0 rows)
--

-- Explanation:
-- Returns nothing because the subquery contains a NULL. Prefer NOT EXISTS.

-- ==================================================
-- Program 12: Latest hire per department
-- Topic: Correlated Subqueries, EXISTS and NOT EXISTS
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To compare a row with its own group.

-- Syntax:
-- SELECT ... FROM t a WHERE a.x > (SELECT AVG(x) FROM t b WHERE b.g = a.g);

-- Query:
SELECT e.employee_name, e.department_id, e.hire_date FROM employees e WHERE e.hire_date=(SELECT MAX(x.hire_date) FROM employees x WHERE x.department_id=e.department_id) ORDER BY e.department_id;

-- Expected Output:
-- employee_name | department_id | hire_date
-- --------------+---------------+-----------
-- Suresh Kumar  | 1             | 2023-08-21
-- Divya Menon   | 2             | 2024-03-18
-- Farhan Ali    | 3             | 2024-01-08
-- Meera Das     | 4             | 2021-09-30
--

-- Explanation:
-- Correlation on the department.
