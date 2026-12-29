-- Introduction, WITH Clause and Simple CTE  (11_CTE)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 01: Simple CTE
-- Topic: Introduction, WITH Clause and Simple CTE
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- It makes complex queries readable, step by step.

-- Syntax:
-- WITH name AS (
--     SELECT ...
-- )
-- SELECT ... FROM name;

-- Query:
WITH high_paid AS (SELECT employee_name, salary FROM employees WHERE salary >= 80000)
SELECT * FROM high_paid ORDER BY salary DESC, employee_name;

-- Expected Output:
-- employee_name | salary
-- --------------+----------
-- Anita Rao     | 120000.00
-- Vikram Singh  | 90000.00
-- Arjun Reddy   | 85000.00
-- Rahul Sharma  | 85000.00
--

-- Explanation:
-- The filter is named and then queried.

-- ==================================================
-- Program 02: CTE with column names
-- Topic: Introduction, WITH Clause and Simple CTE
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- It makes complex queries readable, step by step.

-- Syntax:
-- WITH name AS (
--     SELECT ...
-- )
-- SELECT ... FROM name;

-- Query:
WITH yearly (name, annual) AS (SELECT employee_name, salary*12 FROM employees)
SELECT * FROM yearly WHERE annual > 1000000 ORDER BY annual DESC, name;

-- Expected Output:
-- name         | annual
-- -------------+-----------
-- Anita Rao    | 1440000.00
-- Vikram Singh | 1080000.00
-- Arjun Reddy  | 1020000.00
-- Rahul Sharma | 1020000.00
--

-- Explanation:
-- Columns are named in the header.

-- ==================================================
-- Program 03: CTE referenced twice
-- Topic: Introduction, WITH Clause and Simple CTE
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- It makes complex queries readable, step by step.

-- Syntax:
-- WITH name AS (
--     SELECT ...
-- )
-- SELECT ... FROM name;

-- Query:
WITH dept_pay AS (SELECT department_id, SUM(salary) AS total FROM employees WHERE department_id IS NOT NULL GROUP BY department_id)
SELECT department_id, total FROM dept_pay WHERE total = (SELECT MAX(total) FROM dept_pay);

-- Expected Output:
-- department_id | total
-- --------------+----------
-- 1             | 368000.00
--

-- Explanation:
-- No need to repeat the aggregation.
