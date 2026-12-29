-- Example queries: Window Functions interview questions
USE sql_journey;

-- ==================================================
-- Question 88: ROW_NUMBER versus RANK versus DENSE_RANK?
-- Topic: Window Functions
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: Unique numbers; ties with gaps; ties without gaps.
-- Syntax: see the query below.

-- Query:
SELECT salary, ROW_NUMBER() OVER(ORDER BY salary DESC) AS a, RANK() OVER(ORDER BY salary DESC) AS b, DENSE_RANK() OVER(ORDER BY salary DESC) AS c FROM employees ORDER BY salary DESC, a LIMIT 5;

-- Expected Output:
-- salary    | a | b | c
-- ----------+---+---+--
-- 120000.00 | 1 | 1 | 1
-- 90000.00  | 2 | 2 | 2
-- 85000.00  | 3 | 3 | 3
-- 85000.00  | 4 | 3 | 3
-- 78000.00  | 5 | 5 | 4

-- Explanation:
-- Choose by how ties should count.

-- ==================================================
-- Question 92: How do you compute a running total?
-- Topic: Window Functions
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: SUM with ORDER BY in OVER.
-- Syntax: see the query below.

-- Query:
SELECT order_id, COUNT(*) OVER(ORDER BY order_date, order_id) AS running FROM orders ORDER BY order_date, order_id LIMIT 3;

-- Expected Output:
-- order_id | running
-- ---------+--------
-- 1001     | 1
-- 1002     | 2
-- 1003     | 3

-- Explanation:
-- Use a ROWS frame for row-by-row totals.
