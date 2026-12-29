-- BETWEEN, IN, NOT IN, LIKE, NOT LIKE, IS NULL, IS NOT NULL  (04_SQL_Operators)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 12: BETWEEN
-- Topic: BETWEEN, IN, NOT IN, LIKE, NOT LIKE, IS NULL, IS NOT NULL
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Shorter and clearer than long chains of OR.

-- Syntax:
-- col BETWEEN low AND high
-- col IN (v1, v2)
-- col LIKE 'pattern'
-- col IS [NOT] NULL

-- Query:
SELECT employee_name, salary FROM employees WHERE salary BETWEEN 60000 AND 72000 ORDER BY salary;

-- Expected Output:
-- employee_name | salary
-- --------------+---------
-- Meera Das     | 60000.00
-- Priya Nair    | 65000.00
-- Kamal Basha   | 70000.00
-- Divya Menon   | 72000.00
--

-- Explanation:
-- Both ends are included.

-- ==================================================
-- Program 13: IN
-- Topic: BETWEEN, IN, NOT IN, LIKE, NOT LIKE, IS NULL, IS NOT NULL
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Shorter and clearer than long chains of OR.

-- Syntax:
-- col BETWEEN low AND high
-- col IN (v1, v2)
-- col LIKE 'pattern'
-- col IS [NOT] NULL

-- Query:
SELECT employee_name, city FROM employees WHERE city IN ('Delhi','Mumbai') ORDER BY employee_id;

-- Expected Output:
-- employee_name | city
-- --------------+-------
-- Vikram Singh  | Mumbai
-- Farhan Ali    | Mumbai
-- Neha Gupta    | Delhi
--

-- Explanation:
-- Matches any value in the list.

-- ==================================================
-- Program 14: NOT IN
-- Topic: BETWEEN, IN, NOT IN, LIKE, NOT LIKE, IS NULL, IS NOT NULL
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Shorter and clearer than long chains of OR.

-- Syntax:
-- col BETWEEN low AND high
-- col IN (v1, v2)
-- col LIKE 'pattern'
-- col IS [NOT] NULL

-- Query:
SELECT employee_name, city FROM employees WHERE city NOT IN ('Bengaluru','Hyderabad') ORDER BY employee_id;

-- Expected Output:
-- employee_name | city
-- --------------+----------
-- Kamal Basha   | Anantapur
-- Vikram Singh  | Mumbai
-- Sneha Iyer    | Chennai
-- Farhan Ali    | Mumbai
-- Suresh Kumar  | Chennai
-- Neha Gupta    | Delhi
--

-- Explanation:
-- The NULL city row is not returned.

-- ==================================================
-- Program 15: NOT IN with NULL in the list
-- Topic: BETWEEN, IN, NOT IN, LIKE, NOT LIKE, IS NULL, IS NOT NULL
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Shorter and clearer than long chains of OR.

-- Syntax:
-- col BETWEEN low AND high
-- col IN (v1, v2)
-- col LIKE 'pattern'
-- col IS [NOT] NULL

-- Query:
SELECT COUNT(*) AS matches FROM employees WHERE department_id NOT IN (1, NULL);

-- Expected Output:
-- matches
-- -------
-- 0
--

-- Explanation:
-- A NULL in the list makes the test never true, so the count is 0.

-- ==================================================
-- Program 16: LIKE
-- Topic: BETWEEN, IN, NOT IN, LIKE, NOT LIKE, IS NULL, IS NOT NULL
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Shorter and clearer than long chains of OR.

-- Syntax:
-- col BETWEEN low AND high
-- col IN (v1, v2)
-- col LIKE 'pattern'
-- col IS [NOT] NULL

-- Query:
SELECT employee_name FROM employees WHERE employee_name LIKE 'S%' ORDER BY employee_name;

-- Expected Output:
-- employee_name
-- -------------
-- Sneha Iyer
-- Suresh Kumar
--

-- Explanation:
-- Names starting with S.

-- ==================================================
-- Program 17: NOT LIKE
-- Topic: BETWEEN, IN, NOT IN, LIKE, NOT LIKE, IS NULL, IS NOT NULL
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Shorter and clearer than long chains of OR.

-- Syntax:
-- col BETWEEN low AND high
-- col IN (v1, v2)
-- col LIKE 'pattern'
-- col IS [NOT] NULL

-- Query:
SELECT employee_name FROM employees WHERE employee_name NOT LIKE '%a%' ORDER BY employee_name;

-- Expected Output:
-- (empty result set - 0 rows)
--

-- Explanation:
-- Names with no letter a.

-- ==================================================
-- Program 18: IS NULL and IS NOT NULL
-- Topic: BETWEEN, IN, NOT IN, LIKE, NOT LIKE, IS NULL, IS NOT NULL
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Shorter and clearer than long chains of OR.

-- Syntax:
-- col BETWEEN low AND high
-- col IN (v1, v2)
-- col LIKE 'pattern'
-- col IS [NOT] NULL

-- Query:
SELECT employee_name, department_id, city FROM employees WHERE department_id IS NULL OR city IS NULL ORDER BY employee_id;
SELECT COUNT(*) AS with_city FROM employees WHERE city IS NOT NULL;

-- Expected Output:
-- employee_name | department_id | city
-- --------------+---------------+------
-- Meera Das     | 4             | NULL
-- Neha Gupta    | NULL          | Delhi
--
-- with_city
-- ---------
-- 11
--

-- Explanation:
-- Finds missing values, then counts present ones.
