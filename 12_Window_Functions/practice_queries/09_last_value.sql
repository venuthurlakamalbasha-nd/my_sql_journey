-- Practice: LAST_VALUE()  (12_Window_Functions)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Last product per category by price.
-- Solution:
SELECT category, product_name, LAST_VALUE(product_name) OVER(PARTITION BY category ORDER BY price ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS v FROM products ORDER BY category, price;
-- Result:
-- category    | product_name | v
-- ------------+--------------+---------
-- Electronics | Mouse        | Laptop
-- Electronics | Keyboard     | Laptop
-- Electronics | Monitor      | Laptop
-- Electronics | Laptop       | Laptop
-- Furniture   | Office Chair | Desk
-- Furniture   | Desk         | Desk
-- Stationery  | Notebook     | Pen Pack
-- Stationery  | Pen Pack     | Pen Pack

-- Problem 2: Last order date per customer.
-- Solution:
SELECT DISTINCT customer_id, LAST_VALUE(order_date) OVER(PARTITION BY customer_id ORDER BY order_date ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS d FROM orders ORDER BY customer_id;
-- Result:
-- customer_id | d
-- ------------+-----------
-- 1           | 2025-05-09
-- 2           | 2025-04-02
-- 3           | 2025-06-27
-- 4           | 2025-03-07
-- 5           | 2025-06-14
-- 6           | 2025-04-22
-- 7           | 2025-05-30

-- Problem 3: Last student admitted (by date, id).
-- Solution:
SELECT DISTINCT LAST_VALUE(student_name) OVER(ORDER BY admission_date, student_id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS s FROM students;
-- Result:
-- s
-- -----
-- Gokul

-- Problem 4: Last mark per course ordered by marks.
-- Solution:
SELECT DISTINCT course_id, LAST_VALUE(marks) OVER(PARTITION BY course_id ORDER BY marks ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS m FROM enrollments WHERE marks IS NOT NULL ORDER BY course_id;
-- Result:
-- course_id | m
-- ----------+---
-- 1         | 95
-- 2         | 91
-- 3         | 82

-- Problem 5: Last employee per city alphabetically.
-- Solution:
SELECT DISTINCT city, LAST_VALUE(employee_name) OVER(PARTITION BY city ORDER BY employee_name ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS n FROM employees WHERE city IS NOT NULL ORDER BY city;
-- Result:
-- city      | n
-- ----------+-------------
-- Anantapur | Kamal Basha
-- Bengaluru | Rahul Sharma
-- Chennai   | Suresh Kumar
-- Delhi     | Neha Gupta
-- Hyderabad | Priya Nair
-- Mumbai    | Vikram Singh
