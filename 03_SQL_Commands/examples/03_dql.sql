-- DQL: SELECT  (03_SQL_Commands)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 09: Choose columns
-- Topic: DQL: SELECT
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Every report, screen and dashboard starts with a query.

-- Syntax:
-- SELECT columns FROM table WHERE condition GROUP BY cols HAVING condition ORDER BY cols LIMIT n;

-- Query:
SELECT employee_name, salary FROM employees ORDER BY salary DESC, employee_name LIMIT 5;

-- Expected Output:
-- employee_name | salary
-- --------------+----------
-- Anita Rao     | 120000.00
-- Vikram Singh  | 90000.00
-- Arjun Reddy   | 85000.00
-- Rahul Sharma  | 85000.00
-- Suresh Kumar  | 78000.00
--

-- Explanation:
-- Top five earners; the name breaks ties.

-- ==================================================
-- Program 10: Calculated column
-- Topic: DQL: SELECT
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Every report, screen and dashboard starts with a query.

-- Syntax:
-- SELECT columns FROM table WHERE condition GROUP BY cols HAVING condition ORDER BY cols LIMIT n;

-- Query:
SELECT employee_name, salary * 12 AS annual_salary FROM employees WHERE department_id = 2 ORDER BY employee_name;

-- Expected Output:
-- employee_name | annual_salary
-- --------------+--------------
-- Divya Menon   | 864000.00
-- Kamal Basha   | 840000.00
-- Priya Nair    | 780000.00
--

-- Explanation:
-- Expressions are computed per row; the table is unchanged.

-- ==================================================
-- Program 11: SELECT without a table
-- Topic: DQL: SELECT
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Every report, screen and dashboard starts with a query.

-- Syntax:
-- SELECT columns FROM table WHERE condition GROUP BY cols HAVING condition ORDER BY cols LIMIT n;

-- Query:
SELECT 25 * 4 AS product, 'SQL' AS word;

-- Expected Output:
-- product | word
-- --------+-----
-- 100     | SQL
--

-- Explanation:
-- MySQL allows expressions with no `FROM`.
