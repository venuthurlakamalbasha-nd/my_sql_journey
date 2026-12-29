-- Practice: BETWEEN, IN, NOT IN, LIKE, NOT LIKE, IS NULL, IS NOT NULL  (04_SQL_Operators)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Names whose second letter is r.
-- Solution:
SELECT employee_name FROM employees WHERE employee_name LIKE '_r%' ORDER BY employee_name;
-- Result:
-- employee_name
-- -------------
-- Arjun Reddy
-- Priya Nair

-- Problem 2: Salary outside 55000 to 85000.
-- Solution:
SELECT employee_name, salary FROM employees WHERE salary NOT BETWEEN 55000 AND 85000 ORDER BY salary;
-- Result:
-- employee_name | salary
-- --------------+----------
-- Neha Gupta    | 50000.00
-- Vikram Singh  | 90000.00
-- Anita Rao     | 120000.00

-- Problem 3: Hired in 2023 using BETWEEN.
-- Solution:
SELECT employee_name FROM employees WHERE hire_date BETWEEN '2023-01-01' AND '2023-12-31' ORDER BY hire_date;
-- Result:
-- employee_name
-- -------------
-- Kamal Basha
-- Sneha Iyer
-- Suresh Kumar

-- Problem 4: Employees without a manager.
-- Solution:
SELECT employee_name FROM employees WHERE manager_id IS NULL;
-- Result:
-- employee_name
-- -------------
-- Anita Rao

-- Problem 5: Names ending with 'a' or 'i'.
-- Solution:
SELECT employee_name FROM employees WHERE employee_name LIKE '%a' OR employee_name LIKE '%i' ORDER BY employee_name;
-- Result:
-- employee_name
-- -------------
-- Farhan Ali
-- Kamal Basha
-- Neha Gupta
-- Rahul Sharma
