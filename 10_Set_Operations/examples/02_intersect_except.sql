-- INTERSECT and EXCEPT  (10_Set_Operations)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 04: INTERSECT
-- Topic: INTERSECT and EXCEPT
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To compare two sets.

-- Syntax:
-- query1 INTERSECT query2;
-- query1 EXCEPT query2;

-- Query:
SELECT city FROM employees INTERSECT SELECT city FROM customers ORDER BY city;

-- Expected Output:
-- city
-- ---------
-- Bengaluru
-- Chennai
-- Delhi
-- Hyderabad
-- Mumbai
--

-- Explanation:
-- Cities present in both.

-- ==================================================
-- Program 05: EXCEPT
-- Topic: INTERSECT and EXCEPT
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To compare two sets.

-- Syntax:
-- query1 INTERSECT query2;
-- query1 EXCEPT query2;

-- Query:
SELECT city FROM employees WHERE city IS NOT NULL EXCEPT SELECT city FROM customers ORDER BY city;

-- Expected Output:
-- city
-- ---------
-- Anantapur
--

-- Explanation:
-- Staff cities without customers.

-- ==================================================
-- Program 06: Alternative for MySQL before 8.0.31
-- Topic: INTERSECT and EXCEPT
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To compare two sets.

-- Syntax:
-- query1 INTERSECT query2;
-- query1 EXCEPT query2;

-- Query:
SELECT DISTINCT e.city FROM employees e WHERE EXISTS (SELECT 1 FROM customers c WHERE c.city=e.city) ORDER BY e.city;

-- Expected Output:
-- city
-- ---------
-- Bengaluru
-- Chennai
-- Delhi
-- Hyderabad
-- Mumbai
--

-- Explanation:
-- Same result as INTERSECT here. NULL handling differs in general.
