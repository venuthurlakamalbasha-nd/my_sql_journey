-- NULL Functions: IFNULL, COALESCE, NULLIF  (06_SQL_Functions)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 19: IFNULL
-- Topic: NULL Functions: IFNULL, COALESCE, NULLIF
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- NULL means unknown, and arithmetic with it gives NULL.

-- Syntax:
-- IFNULL(expr, fallback)
-- COALESCE(e1, e2, ..., en)
-- NULLIF(e1, e2)

-- Query:
SELECT customer_name, IFNULL(email,'no email') AS email FROM customers ORDER BY customer_id;

-- Expected Output:
-- customer_name | email
-- --------------+-------------------
-- Asha Traders  | asha@example.com
-- Bharat Stores | bharat@example.com
-- Chitra Mart   | no email
-- Deepak Jain   | deepak@example.com
-- Esha Retail   | esha@example.com
-- Ganesh Rao    | ganesh@example.com
-- Harini S      | no email
-- Imran Khan    | imran@example.com
--

-- Explanation:
-- Replaces missing emails.

-- ==================================================
-- Program 20: COALESCE
-- Topic: NULL Functions: IFNULL, COALESCE, NULLIF
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- NULL means unknown, and arithmetic with it gives NULL.

-- Syntax:
-- IFNULL(expr, fallback)
-- COALESCE(e1, e2, ..., en)
-- NULLIF(e1, e2)

-- Query:
SELECT COALESCE(NULL, NULL, 'third', 'fourth') AS first_present;

-- Expected Output:
-- first_present
-- -------------
-- third
--

-- Explanation:
-- Picks the first present value.

-- ==================================================
-- Program 21: NULLIF for safe division
-- Topic: NULL Functions: IFNULL, COALESCE, NULLIF
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- NULL means unknown, and arithmetic with it gives NULL.

-- Syntax:
-- IFNULL(expr, fallback)
-- COALESCE(e1, e2, ..., en)
-- NULLIF(e1, e2)

-- Query:
SELECT 100 / NULLIF(0,0) AS safe_result, NULLIF(5,7) AS unchanged;

-- Expected Output:
-- safe_result | unchanged
-- ------------+----------
-- NULL        | 5
--

-- Explanation:
-- Turns a zero divisor into NULL.

-- ==================================================
-- Program 22: NULL in aggregates
-- Topic: NULL Functions: IFNULL, COALESCE, NULLIF
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- NULL means unknown, and arithmetic with it gives NULL.

-- Syntax:
-- IFNULL(expr, fallback)
-- COALESCE(e1, e2, ..., en)
-- NULLIF(e1, e2)

-- Query:
SELECT COUNT(*) AS all_rows, COUNT(marks) AS graded, AVG(marks) AS avg_graded, AVG(COALESCE(marks,0)) AS avg_null_as_zero FROM enrollments;

-- Expected Output:
-- all_rows | graded | avg_graded | avg_null_as_zero
-- ---------+--------+------------+-----------------
-- 12       | 11     | 78.4545    | 71.9167
--

-- Explanation:
-- Aggregates skip NULL; replacing it with 0 changes the meaning.
