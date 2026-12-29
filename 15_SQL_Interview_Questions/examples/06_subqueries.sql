-- Example queries: Subqueries interview questions
USE sql_journey;

-- ==================================================
-- Question 77: What is a correlated subquery?
-- Topic: Subqueries
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: One that references the outer row.
-- Syntax: see the query below.

-- Query:
SELECT employee_name FROM employees e WHERE salary>(SELECT AVG(salary) FROM employees x WHERE x.department_id=e.department_id) ORDER BY employee_id;

-- Expected Output:
-- employee_name
-- -------------
-- Anita Rao
-- Kamal Basha
-- Vikram Singh
-- Divya Menon

-- Explanation:
-- Logically evaluated per row.

-- ==================================================
-- Question 83: How do you get the second highest salary?
-- Topic: Subqueries
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: MAX of salaries below the MAX.
-- Syntax: see the query below.

-- Query:
SELECT MAX(salary) AS s FROM employees WHERE salary<(SELECT MAX(salary) FROM employees);

-- Expected Output:
-- s
-- --------
-- 90000.00

-- Explanation:
-- DENSE_RANK is more general.
