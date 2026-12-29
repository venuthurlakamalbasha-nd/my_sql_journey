-- Practice: LAG()  (12_Window_Functions)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Previous salary within department.
-- Solution:
SELECT department_id, employee_name, salary, LAG(salary) OVER(PARTITION BY department_id ORDER BY salary, employee_id) AS other FROM employees ORDER BY department_id, salary, employee_id;
-- Result:
-- department_id | employee_name | salary    | other
-- --------------+---------------+-----------+---------
-- NULL          | Neha Gupta    | 50000.00  | NULL
-- 1             | Suresh Kumar  | 78000.00  | NULL
-- 1             | Rahul Sharma  | 85000.00  | 78000.00
-- 1             | Arjun Reddy   | 85000.00  | 85000.00
-- 1             | Anita Rao     | 120000.00 | 85000.00
-- 2             | Priya Nair    | 65000.00  | NULL
-- 2             | Kamal Basha   | 70000.00  | 65000.00
-- 2             | Divya Menon   | 72000.00  | 70000.00
-- 3             | Sneha Iyer    | 55000.00  | NULL
-- 3             | Farhan Ali    | 55000.00  | 55000.00
-- 3             | Vikram Singh  | 90000.00  | 55000.00
-- 4             | Meera Das     | 60000.00  | NULL

-- Problem 2: Previous order date per customer.
-- Solution:
SELECT customer_id, order_date, LAG(order_date) OVER(PARTITION BY customer_id ORDER BY order_date) AS other_date FROM orders ORDER BY customer_id, order_date;
-- Result:
-- customer_id | order_date | other_date
-- ------------+------------+-----------
-- 1           | 2025-01-12 | NULL
-- 1           | 2025-02-18 | 2025-01-12
-- 1           | 2025-05-09 | 2025-02-18
-- 2           | 2025-01-25 | NULL
-- 2           | 2025-04-02 | 2025-01-25
-- 3           | 2025-02-03 | NULL
-- 3           | 2025-06-27 | 2025-02-03
-- 4           | 2025-03-07 | NULL
-- 5           | 2025-03-15 | NULL
-- 5           | 2025-06-14 | 2025-03-15
-- 6           | 2025-04-22 | NULL
-- 7           | 2025-05-30 | NULL

-- Problem 3: Days between consecutive orders.
-- Solution:
SELECT order_id, ABS(DATEDIFF(LAG(order_date) OVER(ORDER BY order_date, order_id), order_date)) AS gap_days FROM orders ORDER BY order_date, order_id;
-- Result:
-- order_id | gap_days
-- ---------+---------
-- 1001     | NULL
-- 1002     | 13
-- 1003     | 9
-- 1004     | 15
-- 1005     | 17
-- 1006     | 8
-- 1007     | 18
-- 1008     | 20
-- 1009     | 17
-- 1010     | 21
-- 1011     | 15
-- 1012     | 13

-- Problem 4: Previous product price.
-- Solution:
SELECT product_name, price, LAG(price) OVER(ORDER BY price) AS other_price FROM products ORDER BY price;
-- Result:
-- product_name | price    | other_price
-- -------------+----------+------------
-- Notebook     | 80.00    | NULL
-- Pen Pack     | 150.00   | 80.00
-- Mouse        | 600.00   | 150.00
-- Keyboard     | 1200.00  | 600.00
-- Office Chair | 7500.00  | 1200.00
-- Desk         | 12000.00 | 7500.00
-- Monitor      | 14000.00 | 12000.00
-- Laptop       | 55000.00 | 14000.00

-- Problem 5: Previous student's age by id.
-- Solution:
SELECT student_name, age, LAG(age) OVER(ORDER BY student_id) AS other_age FROM students ORDER BY student_id;
-- Result:
-- student_name | age | other_age
-- -------------+-----+----------
-- Aarav        | 21  | NULL
-- Bhavya       | 20  | 21
-- Charan       | 22  | 20
-- Deepika      | 21  | 22
-- Eshan        | 23  | 21
-- Fathima      | 20  | 23
-- Gokul        | 19  | 20
