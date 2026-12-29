-- Subqueries in SELECT, FROM, WHERE and Nested Subqueries  (09_SQL_Subqueries)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 06: In SELECT
-- Topic: Subqueries in SELECT, FROM, WHERE and Nested Subqueries
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To build an answer in layers.

-- Syntax:
-- SELECT (SELECT ...) AS x FROM t;
-- SELECT ... FROM (SELECT ...) AS alias;

-- Query:
SELECT d.department_name, (SELECT COUNT(*) FROM employees e WHERE e.department_id=d.department_id) AS staff FROM departments d ORDER BY d.department_id;

-- Expected Output:
-- department_name | staff
-- ----------------+------
-- Engineering     | 4
-- Data Analytics  | 3
-- Sales           | 3
-- Human Resources | 1
-- Legal           | 0
--

-- Explanation:
-- One value per department.

-- ==================================================
-- Program 07: In FROM
-- Topic: Subqueries in SELECT, FROM, WHERE and Nested Subqueries
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To build an answer in layers.

-- Syntax:
-- SELECT (SELECT ...) AS x FROM t;
-- SELECT ... FROM (SELECT ...) AS alias;

-- Query:
SELECT t.department_id, t.avg_salary FROM (SELECT department_id, ROUND(AVG(salary),2) AS avg_salary FROM employees GROUP BY department_id) AS t WHERE t.avg_salary > 65000 ORDER BY t.department_id;

-- Expected Output:
-- department_id | avg_salary
-- --------------+-----------
-- 1             | 92000.00
-- 2             | 69000.00
-- 3             | 66666.67
--

-- Explanation:
-- Filter on an aggregate by wrapping it.

-- ==================================================
-- Program 08: Nested three levels
-- Topic: Subqueries in SELECT, FROM, WHERE and Nested Subqueries
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To build an answer in layers.

-- Syntax:
-- SELECT (SELECT ...) AS x FROM t;
-- SELECT ... FROM (SELECT ...) AS alias;

-- Query:
SELECT employee_name FROM employees WHERE department_id = (SELECT department_id FROM departments WHERE department_name = (SELECT department_name FROM departments WHERE location='Hyderabad')) ORDER BY employee_id;

-- Expected Output:
-- employee_name
-- -------------
-- Kamal Basha
-- Priya Nair
-- Divya Menon
--

-- Explanation:
-- Inner queries resolve first.
