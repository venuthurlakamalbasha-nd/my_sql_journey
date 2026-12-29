-- Practice: Stored Procedures and Stored Functions (MySQL)  (14_Advanced_SQL)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Function that returns a tax of 10 percent, apply to 5000.
-- Solution:
DROP FUNCTION IF EXISTS tax10;
CREATE FUNCTION tax10(x DECIMAL(10,2)) RETURNS DECIMAL(10,2) DETERMINISTIC RETURN x*0.10;
SELECT tax10(5000) AS tax;
DROP FUNCTION tax10;
-- Result:
-- tax
-- ------
-- 500.00
