-- Example queries: Basic SQL interview questions
USE sql_journey;

-- ==================================================
-- Question 5: What is a foreign key?
-- Topic: Basic SQL
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: A column referring to a key in another or the same table.
-- Syntax: see the query below.

-- Query:
SELECT employee_name, department_id FROM employees ORDER BY employee_id LIMIT 3;

-- Expected Output:
-- employee_name | department_id
-- --------------+--------------
-- Anita Rao     | 1
-- Rahul Sharma  | 1
-- Kamal Basha   | 2

-- Explanation:
-- It enforces referential integrity.

-- ==================================================
-- Question 8: What is NULL?
-- Topic: Basic SQL
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: A marker for a missing or unknown value.
-- Syntax: see the query below.

-- Query:
SELECT employee_name FROM employees WHERE city IS NULL;

-- Expected Output:
-- employee_name
-- -------------
-- Meera Das

-- Explanation:
-- It is not zero or an empty string; test it with IS NULL.

-- ==================================================
-- Question 9: What does DISTINCT do?
-- Topic: Basic SQL
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: Removes duplicate result rows.
-- Syntax: see the query below.

-- Query:
SELECT DISTINCT category FROM products ORDER BY category;

-- Expected Output:
-- category
-- -----------
-- Electronics
-- Furniture
-- Stationery

-- Explanation:
-- It considers all selected columns together.

-- ==================================================
-- Question 12: What is an alias?
-- Topic: Basic SQL
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: A temporary name for a column or table.
-- Syntax: see the query below.

-- Query:
SELECT employee_name AS name FROM employees ORDER BY name LIMIT 3;

-- Expected Output:
-- name
-- -----------
-- Anita Rao
-- Arjun Reddy
-- Divya Menon

-- Explanation:
-- It improves readability.

-- ==================================================
-- Question 13: What does LIMIT do?
-- Topic: Basic SQL
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: Restricts the number of rows returned.
-- Syntax: see the query below.

-- Query:
SELECT product_name FROM products ORDER BY price DESC LIMIT 3;

-- Expected Output:
-- product_name
-- ------------
-- Laptop
-- Monitor
-- Desk

-- Explanation:
-- SQL Server uses TOP or FETCH instead.

-- ==================================================
-- Question 16: What is an aggregate function?
-- Topic: Basic SQL
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: One that returns a single value from many rows.
-- Syntax: see the query below.

-- Query:
SELECT COUNT(*) AS n FROM employees;

-- Expected Output:
-- n
-- --
-- 12

-- Explanation:
-- COUNT, SUM, AVG, MIN and MAX.
