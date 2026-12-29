-- Aggregate Functions: COUNT, SUM, AVG, MIN, MAX  (06_SQL_Functions)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 23: COUNT variations
-- Topic: Aggregate Functions: COUNT, SUM, AVG, MIN, MAX
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Summaries for decisions.

-- Syntax:
-- SELECT COUNT(*), SUM(col), AVG(col), MIN(col), MAX(col) FROM t;

-- Query:
SELECT COUNT(*) AS employees_count, COUNT(city) AS with_city, COUNT(DISTINCT city) AS distinct_cities FROM employees;

-- Expected Output:
-- employees_count | with_city | distinct_cities
-- ----------------+-----------+----------------
-- 12              | 11        | 6
--

-- Explanation:
-- Three different counts.

-- ==================================================
-- Program 24: SUM and AVG
-- Topic: Aggregate Functions: COUNT, SUM, AVG, MIN, MAX
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Summaries for decisions.

-- Syntax:
-- SELECT COUNT(*), SUM(col), AVG(col), MIN(col), MAX(col) FROM t;

-- Query:
SELECT SUM(salary) AS total_salary, ROUND(AVG(salary),2) AS average_salary FROM employees;

-- Expected Output:
-- total_salary | average_salary
-- -------------+---------------
-- 885000.00    | 73750.00
--

-- Explanation:
-- Company payroll and mean.

-- ==================================================
-- Program 25: MIN and MAX
-- Topic: Aggregate Functions: COUNT, SUM, AVG, MIN, MAX
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Summaries for decisions.

-- Syntax:
-- SELECT COUNT(*), SUM(col), AVG(col), MIN(col), MAX(col) FROM t;

-- Query:
SELECT MIN(salary) AS lowest, MAX(salary) AS highest, MIN(hire_date) AS first_hire, MAX(hire_date) AS last_hire FROM employees;

-- Expected Output:
-- lowest   | highest   | first_hire | last_hire
-- ---------+-----------+------------+-----------
-- 50000.00 | 120000.00 | 2019-03-15 | 2024-07-01
--

-- Explanation:
-- Works on numbers and dates.

-- ==================================================
-- Program 26: Empty input
-- Topic: Aggregate Functions: COUNT, SUM, AVG, MIN, MAX
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Summaries for decisions.

-- Syntax:
-- SELECT COUNT(*), SUM(col), AVG(col), MIN(col), MAX(col) FROM t;

-- Query:
SELECT COUNT(*) AS c, SUM(salary) AS s FROM employees WHERE salary > 999999;

-- Expected Output:
-- c | s
-- --+-----
-- 0 | NULL
--

-- Explanation:
-- Count is 0, sum is NULL.
