-- UNION and UNION ALL Operators  (04_SQL_Operators)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
-- NOTE: some programs raise an error ON PURPOSE. In the mysql client use --force;
-- in Workbench, run those programs one at a time.

-- ==================================================
-- Program 24: UNION
-- Topic: UNION and UNION ALL Operators
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To combine similar lists from different places.

-- Syntax:
-- SELECT a FROM t1 UNION [ALL] SELECT a FROM t2 ORDER BY a;

-- Query:
SELECT city FROM employees WHERE city IS NOT NULL UNION SELECT city FROM customers ORDER BY city;

-- Expected Output:
-- city
-- ---------
-- Anantapur
-- Bengaluru
-- Chennai
-- Delhi
-- Hyderabad
-- Mumbai
-- Pune
--

-- Explanation:
-- Each city appears once.

-- ==================================================
-- Program 25: UNION ALL count
-- Topic: UNION and UNION ALL Operators
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To combine similar lists from different places.

-- Syntax:
-- SELECT a FROM t1 UNION [ALL] SELECT a FROM t2 ORDER BY a;

-- Query:
SELECT COUNT(*) AS all_rows FROM (SELECT city FROM employees UNION ALL SELECT city FROM customers) AS t;

-- Expected Output:
-- all_rows
-- --------
-- 20
--

-- Explanation:
-- Every row is kept.

-- ==================================================
-- Program 26: Label the source
-- Topic: UNION and UNION ALL Operators
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To combine similar lists from different places.

-- Syntax:
-- SELECT a FROM t1 UNION [ALL] SELECT a FROM t2 ORDER BY a;

-- Query:
SELECT employee_name AS name, 'employee' AS type FROM employees WHERE city='Chennai'
UNION ALL
SELECT customer_name, 'customer' FROM customers WHERE city='Chennai'
ORDER BY type, name;

-- Expected Output:
-- name         | type
-- -------------+---------
-- Chitra Mart  | customer
-- Harini S     | customer
-- Sneha Iyer   | employee
-- Suresh Kumar | employee
--

-- Explanation:
-- A constant column records where each row came from.

-- ==================================================
-- Program 27: UNION removes duplicates within one side too
-- Topic: UNION and UNION ALL Operators
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To combine similar lists from different places.

-- Syntax:
-- SELECT a FROM t1 UNION [ALL] SELECT a FROM t2 ORDER BY a;

-- Query:
SELECT department_id FROM employees WHERE department_id=1 UNION SELECT 1 ORDER BY department_id;

-- Expected Output:
-- department_id
-- -------------
-- 1
--

-- Explanation:
-- Many rows collapse to one.

-- ==================================================
-- Program 28: Column count mismatch
-- Topic: UNION and UNION ALL Operators
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To combine similar lists from different places.

-- Syntax:
-- SELECT a FROM t1 UNION [ALL] SELECT a FROM t2 ORDER BY a;

-- Query:
SELECT employee_name, city FROM employees UNION SELECT city FROM customers;

-- Expected Error (on purpose):
-- ERROR 1222: The used SELECT statements have a different number of columns
--

-- Explanation:
-- Both sides must have the same number of columns.
