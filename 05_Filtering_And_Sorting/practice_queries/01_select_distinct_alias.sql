-- Practice: SELECT, DISTINCT and Aliases  (05_Filtering_And_Sorting)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Distinct student cities.
-- Solution:
SELECT DISTINCT city FROM students ORDER BY city;
-- Result:
-- city
-- ---------
-- NULL
-- Anantapur
-- Bengaluru
-- Chennai
-- Hyderabad

-- Problem 2: Employee names labelled 'Name'.
-- Solution:
SELECT employee_name AS Name FROM employees ORDER BY Name;
-- Result:
-- Name
-- ------------
-- Anita Rao
-- Arjun Reddy
-- Divya Menon
-- Farhan Ali
-- Kamal Basha
-- Meera Das
-- Neha Gupta
-- Priya Nair
-- Rahul Sharma
-- Sneha Iyer
-- Suresh Kumar
-- Vikram Singh

-- Problem 3: Distinct job-holding departments.
-- Solution:
SELECT DISTINCT department_id FROM employees WHERE department_id IS NOT NULL ORDER BY department_id;
-- Result:
-- department_id
-- -------------
-- 1
-- 2
-- 3
-- 4
