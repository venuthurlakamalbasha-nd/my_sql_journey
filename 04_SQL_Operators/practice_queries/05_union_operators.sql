-- Practice: UNION and UNION ALL Operators  (04_SQL_Operators)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: All distinct names of cities of students and customers.
-- Solution:
SELECT city FROM students WHERE city IS NOT NULL UNION SELECT city FROM customers ORDER BY city;
-- Result:
-- city
-- ---------
-- Anantapur
-- Bengaluru
-- Chennai
-- Delhi
-- Hyderabad
-- Mumbai
-- Pune

-- Problem 2: Departments locations and employee cities without duplicates.
-- Solution:
SELECT location AS place FROM departments UNION SELECT city FROM employees WHERE city IS NOT NULL ORDER BY place;
-- Result:
-- place
-- ---------
-- Anantapur
-- Bengaluru
-- Chennai
-- Delhi
-- Hyderabad
-- Mumbai

-- Problem 3: Count rows of UNION of employee and customer cities.
-- Solution:
SELECT COUNT(*) AS c FROM (SELECT city FROM employees UNION SELECT city FROM customers) t;
-- Result:
-- c
-- -
-- 8
