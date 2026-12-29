-- Example queries: Joins interview questions
USE sql_journey;

-- ==================================================
-- Question 64: What is an INNER JOIN?
-- Topic: Joins
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: Only matching rows.
-- Syntax: see the query below.

-- Query:
SELECT COUNT(*) AS n FROM employees e JOIN departments d USING(department_id);

-- Expected Output:
-- n
-- --
-- 11

-- Explanation:
-- NULL keys never match.

-- ==================================================
-- Question 65: What is a LEFT JOIN?
-- Topic: Joins
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: All left rows plus matches.
-- Syntax: see the query below.

-- Query:
SELECT COUNT(*) AS n FROM employees e LEFT JOIN departments d USING(department_id);

-- Expected Output:
-- n
-- --
-- 12

-- Explanation:
-- Unmatched columns are NULL.

-- ==================================================
-- Question 68: What is a CROSS JOIN?
-- Topic: Joins
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: Every combination of rows.
-- Syntax: see the query below.

-- Query:
SELECT COUNT(*) AS n FROM departments CROSS JOIN courses;

-- Expected Output:
-- n
-- --
-- 20

-- Explanation:
-- Size is the product of row counts.

-- ==================================================
-- Question 70: How do you find rows without a match?
-- Topic: Joins
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: Anti-join with LEFT JOIN and IS NULL, or NOT EXISTS.
-- Syntax: see the query below.

-- Query:
SELECT c.customer_name FROM customers c LEFT JOIN orders o USING(customer_id) WHERE o.order_id IS NULL;

-- Expected Output:
-- customer_name
-- -------------
-- Imran Khan

-- Explanation:
-- Both express the same question.
