-- Practice: ROW_NUMBER()  (12_Window_Functions)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Number employees alphabetically.
-- Solution:
SELECT ROW_NUMBER() OVER(ORDER BY employee_name) AS rn, employee_name FROM employees ORDER BY rn;
-- Result:
-- rn | employee_name
-- ---+--------------
-- 1  | Anita Rao
-- 2  | Arjun Reddy
-- 3  | Divya Menon
-- 4  | Farhan Ali
-- 5  | Kamal Basha
-- 6  | Meera Das
-- 7  | Neha Gupta
-- 8  | Priya Nair
-- 9  | Rahul Sharma
-- 10 | Sneha Iyer
-- 11 | Suresh Kumar
-- 12 | Vikram Singh

-- Problem 2: Latest hire per department.
-- Solution:
WITH r AS (SELECT department_id, employee_name, ROW_NUMBER() OVER(PARTITION BY department_id ORDER BY hire_date DESC) AS rn FROM employees) SELECT department_id, employee_name FROM r WHERE rn=1 ORDER BY department_id;
-- Result:
-- department_id | employee_name
-- --------------+--------------
-- NULL          | Neha Gupta
-- 1             | Suresh Kumar
-- 2             | Divya Menon
-- 3             | Farhan Ali
-- 4             | Meera Das

-- Problem 3: Rows 4 to 6 by salary.
-- Solution:
WITH r AS (SELECT employee_name, ROW_NUMBER() OVER(ORDER BY salary DESC, employee_id) AS rn FROM employees) SELECT * FROM r WHERE rn BETWEEN 4 AND 6 ORDER BY rn;
-- Result:
-- employee_name | rn
-- --------------+---
-- Arjun Reddy   | 4
-- Suresh Kumar  | 5
-- Divya Menon   | 6

-- Problem 4: First order of each customer.
-- Solution:
WITH r AS (SELECT customer_id, order_id, order_date, ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_date) AS rn FROM orders) SELECT customer_id, order_id, order_date FROM r WHERE rn=1 ORDER BY customer_id;
-- Result:
-- customer_id | order_id | order_date
-- ------------+----------+-----------
-- 1           | 1001     | 2025-01-12
-- 2           | 1002     | 2025-01-25
-- 3           | 1003     | 2025-02-03
-- 4           | 1005     | 2025-03-07
-- 5           | 1006     | 2025-03-15
-- 6           | 1008     | 2025-04-22
-- 7           | 1010     | 2025-05-30

-- Problem 5: Costliest product per category.
-- Solution:
WITH r AS (SELECT category, product_name, ROW_NUMBER() OVER(PARTITION BY category ORDER BY price DESC) AS rn FROM products) SELECT category, product_name FROM r WHERE rn=1 ORDER BY category;
-- Result:
-- category    | product_name
-- ------------+-------------
-- Electronics | Laptop
-- Furniture   | Desk
-- Stationery  | Pen Pack
