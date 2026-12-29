-- Example queries: Intermediate SQL interview questions
USE sql_journey;

-- ==================================================
-- Question 19: What is CASE?
-- Topic: Intermediate SQL
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: Conditional logic inside SQL.
-- Syntax: see the query below.

-- Query:
SELECT product_name, CASE WHEN price>5000 THEN 'premium' ELSE 'basic' END AS tier FROM products ORDER BY product_id LIMIT 4;

-- Expected Output:
-- product_name | tier
-- -------------+--------
-- Laptop       | premium
-- Mouse        | basic
-- Keyboard     | basic
-- Office Chair | premium

-- Explanation:
-- The first true branch wins.

-- ==================================================
-- Question 21: What is COALESCE?
-- Topic: Intermediate SQL
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: Returns the first non-NULL argument.
-- Syntax: see the query below.

-- Query:
SELECT customer_name, COALESCE(email,'n/a') AS email FROM customers ORDER BY customer_id LIMIT 3;

-- Expected Output:
-- customer_name | email
-- --------------+-------------------
-- Asha Traders  | asha@example.com
-- Bharat Stores | bharat@example.com
-- Chitra Mart   | n/a

-- Explanation:
-- It is standard SQL.

-- ==================================================
-- Question 23: How do you find duplicate values?
-- Topic: Intermediate SQL
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: GROUP BY the column and keep COUNT(*) > 1.
-- Syntax: see the query below.

-- Query:
SELECT salary, COUNT(*) AS n FROM employees GROUP BY salary HAVING COUNT(*)>1 ORDER BY salary;

-- Expected Output:
-- salary   | n
-- ---------+--
-- 55000.00 | 2
-- 85000.00 | 2

-- Explanation:
-- Group by all columns that define a duplicate.
