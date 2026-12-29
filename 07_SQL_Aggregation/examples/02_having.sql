-- HAVING and WHERE vs HAVING  (07_SQL_Aggregation)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
-- NOTE: some programs raise an error ON PURPOSE. In the mysql client use --force;
-- in Workbench, run those programs one at a time.

-- ==================================================
-- Program 05: Departments with 3 or more employees
-- Topic: HAVING and WHERE vs HAVING
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Aggregates cannot be used in `WHERE`.

-- Syntax:
-- SELECT g, AGG(c) FROM t WHERE row_condition GROUP BY g HAVING group_condition;

-- Query:
SELECT department_id, COUNT(*) AS n FROM employees GROUP BY department_id HAVING COUNT(*) >= 3 ORDER BY department_id;

-- Expected Output:
-- department_id | n
-- --------------+--
-- 1             | 4
-- 2             | 3
-- 3             | 3
--

-- Explanation:
-- Small groups are removed.

-- ==================================================
-- Program 06: WHERE and HAVING together
-- Topic: HAVING and WHERE vs HAVING
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Aggregates cannot be used in `WHERE`.

-- Syntax:
-- SELECT g, AGG(c) FROM t WHERE row_condition GROUP BY g HAVING group_condition;

-- Query:
SELECT department_id, ROUND(AVG(salary),2) AS avg_salary FROM employees WHERE hire_date >= '2022-01-01' GROUP BY department_id HAVING AVG(salary) > 60000 ORDER BY department_id;

-- Expected Output:
-- department_id | avg_salary
-- --------------+-----------
-- 1             | 81500.00
-- 2             | 69000.00
--

-- Explanation:
-- Rows filtered first, then groups.

-- ==================================================
-- Program 07: Cities with more than one employee
-- Topic: HAVING and WHERE vs HAVING
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Aggregates cannot be used in `WHERE`.

-- Syntax:
-- SELECT g, AGG(c) FROM t WHERE row_condition GROUP BY g HAVING group_condition;

-- Query:
SELECT city, COUNT(*) AS n FROM employees WHERE city IS NOT NULL GROUP BY city HAVING n > 1 ORDER BY city;

-- Expected Output:
-- city      | n
-- ----------+--
-- Bengaluru | 3
-- Chennai   | 2
-- Hyderabad | 2
-- Mumbai    | 2
--

-- Explanation:
-- MySQL allows the alias in HAVING.

-- ==================================================
-- Program 08: Aggregate in WHERE
-- Topic: HAVING and WHERE vs HAVING
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Aggregates cannot be used in `WHERE`.

-- Syntax:
-- SELECT g, AGG(c) FROM t WHERE row_condition GROUP BY g HAVING group_condition;

-- Query:
SELECT department_id FROM employees WHERE COUNT(*) > 2 GROUP BY department_id;

-- Expected Error (on purpose):
-- ERROR 1111: Invalid use of group function
--

-- Explanation:
-- Use HAVING instead.
