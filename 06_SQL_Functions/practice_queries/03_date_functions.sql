-- Practice: Date and Time Functions  (06_SQL_Functions)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Orders placed in March 2025.
-- Solution:
SELECT order_id, order_date FROM orders WHERE order_date >= '2025-03-01' AND order_date < '2025-04-01' ORDER BY order_id;
-- Result:
-- order_id | order_date
-- ---------+-----------
-- 1005     | 2025-03-07
-- 1006     | 2025-03-15

-- Problem 2: Employees hired in the month of January (any year).
-- Solution:
SELECT employee_name FROM employees WHERE MONTH(hire_date)=1 ORDER BY employee_id;
-- Result:
-- employee_name
-- -------------
-- Kamal Basha
-- Farhan Ali

-- Problem 3: Days between first and last order.
-- Solution:
SELECT DATEDIFF(MAX(order_date), MIN(order_date)) AS days FROM orders;
-- Result:
-- days
-- ----
-- 166
