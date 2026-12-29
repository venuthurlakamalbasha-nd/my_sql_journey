-- UNION, UNION ALL and Combining Multiple Queries  (10_Set_Operations)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 01: Three sources
-- Topic: UNION, UNION ALL and Combining Multiple Queries
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To merge lists from different tables.

-- Syntax:
-- query1 UNION [ALL] query2 UNION [ALL] query3 ORDER BY col LIMIT n;

-- Query:
SELECT city, 'employee' AS source FROM employees WHERE city='Hyderabad'
UNION SELECT city, 'customer' FROM customers WHERE city='Hyderabad'
UNION SELECT city, 'student' FROM students WHERE city='Hyderabad'
ORDER BY source;

-- Expected Output:
-- city      | source
-- ----------+---------
-- Hyderabad | customer
-- Hyderabad | employee
-- Hyderabad | student
--

-- Explanation:
-- Rows differ by source, so none is removed.

-- ==================================================
-- Program 02: Duplicate handling
-- Topic: UNION, UNION ALL and Combining Multiple Queries
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To merge lists from different tables.

-- Syntax:
-- query1 UNION [ALL] query2 UNION [ALL] query3 ORDER BY col LIMIT n;

-- Query:
SELECT 1 AS n UNION SELECT 1 UNION SELECT NULL UNION SELECT NULL ORDER BY n;

-- Expected Output:
-- n
-- ----
-- NULL
-- 1
--

-- Explanation:
-- Set operations treat two NULLs as duplicates.

-- ==================================================
-- Program 03: LIMIT each part
-- Topic: UNION, UNION ALL and Combining Multiple Queries
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To merge lists from different tables.

-- Syntax:
-- query1 UNION [ALL] query2 UNION [ALL] query3 ORDER BY col LIMIT n;

-- Query:
(SELECT employee_name AS name FROM employees ORDER BY salary DESC, employee_id LIMIT 2)
UNION ALL
(SELECT student_name FROM students ORDER BY age DESC, student_id LIMIT 2)
ORDER BY name;

-- Expected Output:
-- name
-- ------------
-- Anita Rao
-- Charan
-- Eshan
-- Vikram Singh
--

-- Explanation:
-- Parentheses allow each part its own limit.
