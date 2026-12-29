-- Practice: Numeric Types: INT, BIGINT, FLOAT, DOUBLE, DECIMAL, BOOLEAN  (02_Data_Types_And_Constraints)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Divide 7 by 2 and show both normal and integer division.
-- Solution:
SELECT 7/2 AS normal_division, 7 DIV 2 AS integer_division;
-- Result:
-- normal_division | integer_division
-- ----------------+-----------------
-- 3.5000          | 3

-- Problem 2: Cast 45.678 to DECIMAL(6,1).
-- Solution:
SELECT CAST(45.678 AS DECIMAL(6,1)) AS rounded;
-- Result:
-- rounded
-- -------
-- 45.7
