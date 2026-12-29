-- Practice: LEAD()  (12_Window_Functions)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Next salary within department.
-- Solution:
SELECT department_id, employee_name, salary, LEAD(salary) OVER(PARTITION BY department_id ORDER BY salary, employee_id) AS other FROM employees ORDER BY department_id, salary, employee_id;
-- Result:
-- department_id | employee_name | salary    | other
-- --------------+---------------+-----------+----------
-- NULL          | Neha Gupta    | 50000.00  | NULL
-- 1             | Suresh Kumar  | 78000.00  | 85000.00
-- 1             | Rahul Sharma  | 85000.00  | 85000.00
-- 1             | Arjun Reddy   | 85000.00  | 120000.00
-- 1             | Anita Rao     | 120000.00 | NULL
-- 2             | Priya Nair    | 65000.00  | 70000.00
-- 2             | Kamal Basha   | 70000.00  | 72000.00
-- 2             | Divya Menon   | 72000.00  | NULL
-- 3             | Sneha Iyer    | 55000.00  | 55000.00
-- 3             | Farhan Ali    | 55000.00  | 90000.00
-- 3             | Vikram Singh  | 90000.00  | NULL
-- 4             | Meera Das     | 60000.00  | NULL

-- Problem 2: Next order date per customer.
-- Solution:
SELECT customer_id, order_date, LEAD(order_date) OVER(PARTITION BY customer_id ORDER BY order_date) AS other_date FROM orders ORDER BY customer_id, order_date;
-- Result:
-- customer_id | order_date | other_date
-- ------------+------------+-----------
-- 1           | 2025-01-12 | 2025-02-18
-- 1           | 2025-02-18 | 2025-05-09
-- 1           | 2025-05-09 | NULL
-- 2           | 2025-01-25 | 2025-04-02
-- 2           | 2025-04-02 | NULL
-- 3           | 2025-02-03 | 2025-06-27
-- 3           | 2025-06-27 | NULL
-- 4           | 2025-03-07 | NULL
-- 5           | 2025-03-15 | 2025-06-14
-- 5           | 2025-06-14 | NULL
-- 6           | 2025-04-22 | NULL
-- 7           | 2025-05-30 | NULL

-- Problem 3: Days between consecutive orders.
-- Solution:
SELECT order_id, ABS(DATEDIFF(LEAD(order_date) OVER(ORDER BY order_date, order_id), order_date)) AS gap_days FROM orders ORDER BY order_date, order_id;
-- Result:
-- order_id | gap_days
-- ---------+---------
-- 1001     | 13
-- 1002     | 9
-- 1003     | 15
-- 1004     | 17
-- 1005     | 8
-- 1006     | 18
-- 1007     | 20
-- 1008     | 17
-- 1009     | 21
-- 1010     | 15
-- 1011     | 13
-- 1012     | NULL

-- Problem 4: Next product price.
-- Solution:
SELECT product_name, price, LEAD(price) OVER(ORDER BY price) AS other_price FROM products ORDER BY price;
-- Result:
-- product_name | price    | other_price
-- -------------+----------+------------
-- Notebook     | 80.00    | 150.00
-- Pen Pack     | 150.00   | 600.00
-- Mouse        | 600.00   | 1200.00
-- Keyboard     | 1200.00  | 7500.00
-- Office Chair | 7500.00  | 12000.00
-- Desk         | 12000.00 | 14000.00
-- Monitor      | 14000.00 | 55000.00
-- Laptop       | 55000.00 | NULL

-- Problem 5: Next student's age by id.
-- Solution:
SELECT student_name, age, LEAD(age) OVER(ORDER BY student_id) AS other_age FROM students ORDER BY student_id;
-- Result:
-- student_name | age | other_age
-- -------------+-----+----------
-- Aarav        | 21  | 20
-- Bhavya       | 20  | 22
-- Charan       | 22  | 21
-- Deepika      | 21  | 23
-- Eshan        | 23  | 20
-- Fathima      | 20  | 19
-- Gokul        | 19  | NULL
