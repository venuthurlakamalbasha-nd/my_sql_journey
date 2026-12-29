-- Practice: INTERSECT and EXCEPT  (10_Set_Operations)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Customer cities without employees.
-- Solution:
SELECT city FROM customers EXCEPT SELECT city FROM employees ORDER BY city;
-- Result:
-- city
-- ----
-- Pune

-- Problem 2: Cities shared by students and employees.
-- Solution:
SELECT city FROM students INTERSECT SELECT city FROM employees ORDER BY city;
-- Result:
-- city
-- ---------
-- NULL
-- Anantapur
-- Bengaluru
-- Chennai
-- Hyderabad
