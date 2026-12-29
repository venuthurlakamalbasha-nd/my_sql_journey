-- Example queries: Advanced SQL interview questions
USE sql_journey;

-- ==================================================
-- Question 33: What is a CTE?
-- Topic: Advanced SQL
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: A named result defined with WITH for one statement.
-- Syntax: see the query below.

-- Query:
WITH t AS (SELECT MAX(salary) AS m FROM employees) SELECT m FROM t;

-- Expected Output:
-- m
-- ---------
-- 120000.00

-- Explanation:
-- It can be recursive.

-- ==================================================
-- Question 35: What is a window function?
-- Topic: Advanced SQL
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: A calculation over related rows that keeps each row.
-- Syntax: see the query below.

-- Query:
SELECT employee_name, SUM(salary) OVER() AS total FROM employees ORDER BY employee_id LIMIT 2;

-- Expected Output:
-- employee_name | total
-- --------------+----------
-- Anita Rao     | 885000.00
-- Rahul Sharma  | 885000.00

-- Explanation:
-- Defined with OVER().
