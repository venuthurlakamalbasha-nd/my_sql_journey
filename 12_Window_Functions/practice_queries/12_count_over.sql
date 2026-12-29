-- Practice: COUNT() OVER()  (12_Window_Functions)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Category count of price.
-- Solution:
SELECT category, product_name, COUNT(*) OVER(PARTITION BY category) AS v FROM products ORDER BY category, product_id;
-- Result:
-- category    | product_name | v
-- ------------+--------------+--
-- Electronics | Laptop       | 4
-- Electronics | Mouse        | 4
-- Electronics | Keyboard     | 4
-- Electronics | Monitor      | 4
-- Furniture   | Office Chair | 2
-- Furniture   | Desk         | 2
-- Stationery  | Notebook     | 2
-- Stationery  | Pen Pack     | 2

-- Problem 2: Cumulative count of order item quantity.
-- Solution:
SELECT order_item_id, COUNT(*) OVER(ORDER BY order_item_id) AS v FROM order_items ORDER BY order_item_id;
-- Result:
-- order_item_id | v
-- --------------+---
-- 1             | 1
-- 2             | 2
-- 3             | 3
-- 4             | 4
-- 5             | 5
-- 6             | 6
-- 7             | 7
-- 8             | 8
-- 9             | 9
-- 10            | 10
-- 11            | 11
-- 12            | 12
-- 13            | 13
-- 14            | 14
-- 15            | 15
-- ... (17 rows in total)

-- Problem 3: Course count of marks.
-- Solution:
SELECT course_id, student_id, COUNT(*) OVER(PARTITION BY course_id) AS v FROM enrollments ORDER BY course_id, student_id;
-- Result:
-- course_id | student_id | v
-- ----------+------------+--
-- 1         | 1          | 5
-- 1         | 2          | 5
-- 1         | 3          | 5
-- 1         | 4          | 5
-- 1         | 6          | 5
-- 2         | 1          | 4
-- 2         | 3          | 4
-- 2         | 4          | 4
-- 2         | 5          | 4
-- 3         | 2          | 3
-- 3         | 3          | 3
-- 3         | 5          | 3

-- Problem 4: Customer order count over time.
-- Solution:
SELECT customer_id, order_date, COUNT(*) OVER(PARTITION BY customer_id ORDER BY order_date) AS v FROM orders ORDER BY customer_id, order_date;
-- Result:
-- customer_id | order_date | v
-- ------------+------------+--
-- 1           | 2025-01-12 | 1
-- 1           | 2025-02-18 | 2
-- 1           | 2025-05-09 | 3
-- 2           | 2025-01-25 | 1
-- 2           | 2025-04-02 | 2
-- 3           | 2025-02-03 | 1
-- 3           | 2025-06-27 | 2
-- 4           | 2025-03-07 | 1
-- 5           | 2025-03-15 | 1
-- 5           | 2025-06-14 | 2
-- 6           | 2025-04-22 | 1
-- 7           | 2025-05-30 | 1

-- Problem 5: City count of salary.
-- Solution:
SELECT city, employee_name, COUNT(*) OVER(PARTITION BY city) AS v FROM employees ORDER BY city, employee_id;
-- Result:
-- city      | employee_name | v
-- ----------+---------------+--
-- NULL      | Meera Das     | 1
-- Anantapur | Kamal Basha   | 1
-- Bengaluru | Anita Rao     | 3
-- Bengaluru | Rahul Sharma  | 3
-- Bengaluru | Divya Menon   | 3
-- Chennai   | Sneha Iyer    | 2
-- Chennai   | Suresh Kumar  | 2
-- Delhi     | Neha Gupta    | 1
-- Hyderabad | Priya Nair    | 2
-- Hyderabad | Arjun Reddy   | 2
-- Mumbai    | Vikram Singh  | 2
-- Mumbai    | Farhan Ali    | 2
