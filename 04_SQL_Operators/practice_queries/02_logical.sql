-- Practice: Logical Operators: AND, OR, NOT  (04_SQL_Operators)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Department 2 employees earning at least 70000.
-- Solution:
SELECT employee_name FROM employees WHERE department_id=2 AND salary>=70000 ORDER BY employee_id;
-- Result:
-- employee_name
-- -------------
-- Kamal Basha
-- Divya Menon

-- Problem 2: Employees from Delhi or Mumbai.
-- Solution:
SELECT employee_name FROM employees WHERE city='Delhi' OR city='Mumbai' ORDER BY employee_id;
-- Result:
-- employee_name
-- -------------
-- Vikram Singh
-- Farhan Ali
-- Neha Gupta

-- Problem 3: Not from Bengaluru (include unknown city).
-- Solution:
SELECT employee_name, city FROM employees WHERE city <> 'Bengaluru' OR city IS NULL ORDER BY employee_id;
-- Result:
-- employee_name | city
-- --------------+----------
-- Kamal Basha   | Anantapur
-- Priya Nair    | Hyderabad
-- Vikram Singh  | Mumbai
-- Sneha Iyer    | Chennai
-- Arjun Reddy   | Hyderabad
-- Meera Das     | NULL
-- Farhan Ali    | Mumbai
-- Suresh Kumar  | Chennai
-- Neha Gupta    | Delhi

-- Problem 4: Hired after 2022 and earning below 60000.
-- Solution:
SELECT employee_name FROM employees WHERE hire_date >= '2023-01-01' AND salary < 60000 ORDER BY employee_id;
-- Result:
-- employee_name
-- -------------
-- Sneha Iyer
-- Farhan Ali
-- Neha Gupta

-- Problem 5: Department 1 or 2, but not from Bengaluru.
-- Solution:
SELECT employee_name FROM employees WHERE department_id IN (1,2) AND NOT city='Bengaluru' ORDER BY employee_id;
-- Result:
-- employee_name
-- -------------
-- Kamal Basha
-- Priya Nair
-- Arjun Reddy
-- Suresh Kumar
