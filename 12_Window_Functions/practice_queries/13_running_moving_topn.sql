-- Practice: Running Total, Moving Average and Top N per Group  (12_Window_Functions)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Running payroll by hire date.
-- Solution:
SELECT hire_date, employee_name, SUM(salary) OVER(ORDER BY hire_date, employee_id) AS running FROM employees ORDER BY hire_date, employee_id;
-- Result:
-- hire_date  | employee_name | running
-- -----------+---------------+----------
-- 2019-03-15 | Anita Rao     | 120000.00
-- 2020-05-25 | Vikram Singh  | 210000.00
-- 2021-07-01 | Rahul Sharma  | 295000.00
-- 2021-09-30 | Meera Das     | 355000.00
-- 2022-02-14 | Arjun Reddy   | 440000.00
-- 2022-11-20 | Priya Nair    | 505000.00
-- 2023-01-10 | Kamal Basha   | 575000.00
-- 2023-06-05 | Sneha Iyer    | 630000.00
-- 2023-08-21 | Suresh Kumar  | 708000.00
-- 2024-01-08 | Farhan Ali    | 763000.00
-- 2024-03-18 | Divya Menon   | 835000.00
-- 2024-07-01 | Neha Gupta    | 885000.00

-- Problem 2: Top 2 costliest products per category.
-- Solution:
WITH r AS (SELECT category, product_name, price, ROW_NUMBER() OVER(PARTITION BY category ORDER BY price DESC) AS rn FROM products) SELECT category, product_name, price FROM r WHERE rn<=2 ORDER BY category, rn;
-- Result:
-- category    | product_name | price
-- ------------+--------------+---------
-- Electronics | Laptop       | 55000.00
-- Electronics | Monitor      | 14000.00
-- Furniture   | Desk         | 12000.00
-- Furniture   | Office Chair | 7500.00
-- Stationery  | Pen Pack     | 150.00
-- Stationery  | Notebook     | 80.00
