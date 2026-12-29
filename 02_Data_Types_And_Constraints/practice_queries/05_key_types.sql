-- Practice: Candidate, Composite, Alternate and Surrogate Keys  (02_Data_Types_And_Constraints)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Is employees.email a candidate key in the data?
-- Solution:
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT email) AS distinct_emails FROM employees;
-- Result:
-- total_rows | distinct_emails
-- -----------+----------------
-- 12         | 12
