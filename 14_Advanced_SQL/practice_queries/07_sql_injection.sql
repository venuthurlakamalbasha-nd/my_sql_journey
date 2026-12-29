-- Practice: SQL Injection Prevention and Parameterized Queries  (14_Advanced_SQL)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Prepared query for products cheaper than a value.
-- Solution:
PREPARE p FROM 'SELECT product_name FROM products WHERE price < ? ORDER BY price';
SET @m = 1000;
EXECUTE p USING @m;
DEALLOCATE PREPARE p;
-- Result:
-- product_name
-- ------------
-- Notebook
-- Pen Pack
-- Mouse
