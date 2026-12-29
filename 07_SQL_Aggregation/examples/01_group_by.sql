-- GROUP BY (one and many columns) and Multiple Aggregates  (07_SQL_Aggregation)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 01: Department-wise employee count
-- Topic: GROUP BY (one and many columns) and Multiple Aggregates
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To answer "per department", "per month", "per customer".

-- Syntax:
-- SELECT group_col, AGG(col) FROM t GROUP BY group_col;

-- Query:
SELECT department_id, COUNT(*) AS employee_count FROM employees GROUP BY department_id ORDER BY department_id;

-- Expected Output:
-- department_id | employee_count
-- --------------+---------------
-- NULL          | 1
-- 1             | 4
-- 2             | 3
-- 3             | 3
-- 4             | 1
--

-- Explanation:
-- NULL department forms its own group.

-- ==================================================
-- Program 02: Highest and average salary by department
-- Topic: GROUP BY (one and many columns) and Multiple Aggregates
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To answer "per department", "per month", "per customer".

-- Syntax:
-- SELECT group_col, AGG(col) FROM t GROUP BY group_col;

-- Query:
SELECT department_id, COUNT(*) AS n, MAX(salary) AS highest, ROUND(AVG(salary),2) AS average FROM employees GROUP BY department_id ORDER BY department_id;

-- Expected Output:
-- department_id | n | highest   | average
-- --------------+---+-----------+---------
-- NULL          | 1 | 50000.00  | 50000.00
-- 1             | 4 | 120000.00 | 92000.00
-- 2             | 3 | 72000.00  | 69000.00
-- 3             | 3 | 90000.00  | 66666.67
-- 4             | 1 | 60000.00  | 60000.00
--

-- Explanation:
-- Several aggregates at once.

-- ==================================================
-- Program 03: Group by two columns
-- Topic: GROUP BY (one and many columns) and Multiple Aggregates
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To answer "per department", "per month", "per customer".

-- Syntax:
-- SELECT group_col, AGG(col) FROM t GROUP BY group_col;

-- Query:
SELECT department_id, city, COUNT(*) AS n FROM employees GROUP BY department_id, city ORDER BY department_id, city;

-- Expected Output:
-- department_id | city      | n
-- --------------+-----------+--
-- NULL          | Delhi     | 1
-- 1             | Bengaluru | 2
-- 1             | Chennai   | 1
-- 1             | Hyderabad | 1
-- 2             | Anantapur | 1
-- 2             | Bengaluru | 1
-- 2             | Hyderabad | 1
-- 3             | Chennai   | 1
-- 3             | Mumbai    | 2
-- 4             | NULL      | 1
--

-- Explanation:
-- One group per unique pair.

-- ==================================================
-- Program 04: Subtotals with ROLLUP (MySQL syntax)
-- Topic: GROUP BY (one and many columns) and Multiple Aggregates
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To answer "per department", "per month", "per customer".

-- Syntax:
-- SELECT group_col, AGG(col) FROM t GROUP BY group_col;

-- Query:
SELECT department_id, SUM(salary) AS total FROM employees WHERE department_id IS NOT NULL GROUP BY department_id WITH ROLLUP ORDER BY department_id IS NULL, department_id;

-- Expected Output:
-- department_id | total
-- --------------+----------
-- 1             | 368000.00
-- 2             | 207000.00
-- 3             | 200000.00
-- 4             | 60000.00
-- NULL          | 835000.00
--

-- Explanation:
-- The NULL row is the grand total.
