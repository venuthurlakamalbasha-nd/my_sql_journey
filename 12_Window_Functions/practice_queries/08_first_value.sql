-- Practice: FIRST_VALUE()  (12_Window_Functions)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: First product per category by price.
-- Solution:
SELECT category, product_name, FIRST_VALUE(product_name) OVER(PARTITION BY category ORDER BY price) AS v FROM products ORDER BY category, price;
-- Result:
-- category    | product_name | v
-- ------------+--------------+-------------
-- Electronics | Mouse        | Mouse
-- Electronics | Keyboard     | Mouse
-- Electronics | Monitor      | Mouse
-- Electronics | Laptop       | Mouse
-- Furniture   | Office Chair | Office Chair
-- Furniture   | Desk         | Office Chair
-- Stationery  | Notebook     | Notebook
-- Stationery  | Pen Pack     | Notebook

-- Problem 2: First order date per customer.
-- Solution:
SELECT DISTINCT customer_id, FIRST_VALUE(order_date) OVER(PARTITION BY customer_id ORDER BY order_date) AS d FROM orders ORDER BY customer_id;
-- Result:
-- customer_id | d
-- ------------+-----------
-- 1           | 2025-01-12
-- 2           | 2025-01-25
-- 3           | 2025-02-03
-- 4           | 2025-03-07
-- 5           | 2025-03-15
-- 6           | 2025-04-22
-- 7           | 2025-05-30

-- Problem 3: First student admitted (by date, id).
-- Solution:
SELECT DISTINCT FIRST_VALUE(student_name) OVER(ORDER BY admission_date, student_id) AS s FROM students;
-- Result:
-- s
-- ------
-- Charan

-- Problem 4: First mark per course ordered by marks.
-- Solution:
SELECT DISTINCT course_id, FIRST_VALUE(marks) OVER(PARTITION BY course_id ORDER BY marks) AS m FROM enrollments WHERE marks IS NOT NULL ORDER BY course_id;
-- Result:
-- course_id | m
-- ----------+---
-- 1         | 67
-- 2         | 76
-- 3         | 45

-- Problem 5: First employee per city alphabetically.
-- Solution:
SELECT DISTINCT city, FIRST_VALUE(employee_name) OVER(PARTITION BY city ORDER BY employee_name) AS n FROM employees WHERE city IS NOT NULL ORDER BY city;
-- Result:
-- city      | n
-- ----------+------------
-- Anantapur | Kamal Basha
-- Bengaluru | Anita Rao
-- Chennai   | Sneha Iyer
-- Delhi     | Neha Gupta
-- Hyderabad | Arjun Reddy
-- Mumbai    | Farhan Ali
