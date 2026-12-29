-- FULL OUTER JOIN and the MySQL Alternative  (08_SQL_Joins)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
-- NOTE: some programs raise an error ON PURPOSE. In the mysql client use --force;
-- in Workbench, run those programs one at a time.

-- ==================================================
-- Program 16: MySQL emulation
-- Topic: FULL OUTER JOIN and the MySQL Alternative
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- For reconciliation between two lists.

-- Syntax:
-- -- PostgreSQL / SQL Server (NOT MySQL):
-- -- SELECT ... FROM a FULL OUTER JOIN b ON ...;
-- -- MySQL:
-- SELECT ... FROM a LEFT JOIN b ON ...
-- UNION ALL
-- SELECT ... FROM a RIGHT JOIN b ON ... WHERE a.key IS NULL;

-- Query:
SELECT e.employee_name, d.department_name FROM employees e LEFT JOIN departments d ON d.department_id=e.department_id
UNION ALL
SELECT e.employee_name, d.department_name FROM employees e RIGHT JOIN departments d ON d.department_id=e.department_id WHERE e.employee_id IS NULL
ORDER BY department_name, employee_name;

-- Expected Output:
-- employee_name | department_name
-- --------------+----------------
-- Neha Gupta    | NULL
-- Divya Menon   | Data Analytics
-- Kamal Basha   | Data Analytics
-- Priya Nair    | Data Analytics
-- Anita Rao     | Engineering
-- Arjun Reddy   | Engineering
-- Rahul Sharma  | Engineering
-- Suresh Kumar  | Engineering
-- Meera Das     | Human Resources
-- NULL          | Legal
-- Farhan Ali    | Sales
-- Sneha Iyer    | Sales
-- Vikram Singh  | Sales
--

-- Explanation:
-- Includes Neha (no department) and Legal (no employee).

-- ==================================================
-- Program 17: Only the unmatched rows
-- Topic: FULL OUTER JOIN and the MySQL Alternative
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- For reconciliation between two lists.

-- Syntax:
-- -- PostgreSQL / SQL Server (NOT MySQL):
-- -- SELECT ... FROM a FULL OUTER JOIN b ON ...;
-- -- MySQL:
-- SELECT ... FROM a LEFT JOIN b ON ...
-- UNION ALL
-- SELECT ... FROM a RIGHT JOIN b ON ... WHERE a.key IS NULL;

-- Query:
SELECT e.employee_name, d.department_name FROM employees e LEFT JOIN departments d ON d.department_id=e.department_id WHERE d.department_id IS NULL
UNION ALL
SELECT e.employee_name, d.department_name FROM employees e RIGHT JOIN departments d ON d.department_id=e.department_id WHERE e.employee_id IS NULL
ORDER BY department_name, employee_name;

-- Expected Output:
-- employee_name | department_name
-- --------------+----------------
-- Neha Gupta    | NULL
-- NULL          | Legal
--

-- Explanation:
-- The two mismatches only.

-- ==================================================
-- Program 18: FULL OUTER JOIN fails in MySQL
-- Topic: FULL OUTER JOIN and the MySQL Alternative
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- For reconciliation between two lists.

-- Syntax:
-- -- PostgreSQL / SQL Server (NOT MySQL):
-- -- SELECT ... FROM a FULL OUTER JOIN b ON ...;
-- -- MySQL:
-- SELECT ... FROM a LEFT JOIN b ON ...
-- UNION ALL
-- SELECT ... FROM a RIGHT JOIN b ON ... WHERE a.key IS NULL;

-- Query:
SELECT * FROM employees e FULL OUTER JOIN departments d ON d.department_id=e.department_id;

-- Expected Error (on purpose):
-- ERROR 1064: You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'FULL OUTER JOIN departments d ON d.department_id=e.department_id' at line 1
--

-- Explanation:
-- MySQL reads FULL as a table alias, then rejects OUTER.
