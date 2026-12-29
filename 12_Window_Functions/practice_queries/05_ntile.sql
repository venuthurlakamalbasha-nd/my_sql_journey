-- Practice: NTILE()  (12_Window_Functions)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Split students into 2 groups by age.
-- Solution:
SELECT student_name, NTILE(2) OVER(ORDER BY age, student_id) AS grp FROM students ORDER BY grp, age, student_id;
-- Result:
-- student_name | grp
-- -------------+----
-- Gokul        | 1
-- Bhavya       | 1
-- Fathima      | 1
-- Aarav        | 1
-- Deepika      | 2
-- Charan       | 2
-- Eshan        | 2

-- Problem 2: Top quartile earners.
-- Solution:
WITH q AS (SELECT employee_name, NTILE(4) OVER(ORDER BY salary DESC, employee_id) AS t FROM employees) SELECT employee_name FROM q WHERE t=1 ORDER BY employee_name;
-- Result:
-- employee_name
-- -------------
-- Anita Rao
-- Rahul Sharma
-- Vikram Singh

-- Problem 3: Two halves per department by salary.
-- Solution:
SELECT department_id, employee_name, NTILE(2) OVER(PARTITION BY department_id ORDER BY salary DESC, employee_id) AS half FROM employees ORDER BY department_id, half, employee_id;
-- Result:
-- department_id | employee_name | half
-- --------------+---------------+-----
-- NULL          | Neha Gupta    | 1
-- 1             | Anita Rao     | 1
-- 1             | Rahul Sharma  | 1
-- 1             | Arjun Reddy   | 2
-- 1             | Suresh Kumar  | 2
-- 2             | Kamal Basha   | 1
-- 2             | Divya Menon   | 1
-- 2             | Priya Nair    | 2
-- 3             | Vikram Singh  | 1
-- 3             | Sneha Iyer    | 1
-- 3             | Farhan Ali    | 2
-- 4             | Meera Das     | 1

-- Problem 4: Orders in three periods.
-- Solution:
SELECT order_id, NTILE(3) OVER(ORDER BY order_date) AS period_no FROM orders ORDER BY order_date;
-- Result:
-- order_id | period_no
-- ---------+----------
-- 1001     | 1
-- 1002     | 1
-- 1003     | 1
-- 1004     | 1
-- 1005     | 2
-- 1006     | 2
-- 1007     | 2
-- 1008     | 2
-- 1009     | 3
-- 1010     | 3
-- 1011     | 3
-- 1012     | 3

-- Problem 5: Product price terciles.
-- Solution:
SELECT product_name, NTILE(3) OVER(ORDER BY price DESC) AS tier FROM products ORDER BY price DESC;
-- Result:
-- product_name | tier
-- -------------+-----
-- Laptop       | 1
-- Monitor      | 1
-- Desk         | 1
-- Office Chair | 2
-- Keyboard     | 2
-- Mouse        | 2
-- Pen Pack     | 3
-- Notebook     | 3
