-- Practice: SUM() OVER()  (12_Window_Functions)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Category total of price.
-- Solution:
SELECT category, product_name, SUM(price) OVER(PARTITION BY category) AS v FROM products ORDER BY category, product_id;
-- Result:
-- category    | product_name | v
-- ------------+--------------+---------
-- Electronics | Laptop       | 70800.00
-- Electronics | Mouse        | 70800.00
-- Electronics | Keyboard     | 70800.00
-- Electronics | Monitor      | 70800.00
-- Furniture   | Office Chair | 19500.00
-- Furniture   | Desk         | 19500.00
-- Stationery  | Notebook     | 230.00
-- Stationery  | Pen Pack     | 230.00

-- Problem 2: Cumulative total of order item quantity.
-- Solution:
SELECT order_item_id, SUM(quantity) OVER(ORDER BY order_item_id) AS v FROM order_items ORDER BY order_item_id;
-- Result:
-- order_item_id | v
-- --------------+----
-- 1             | 1
-- 2             | 3
-- 3             | 7
-- 4             | 57
-- 5             | 67
-- 6             | 72
-- 7             | 73
-- 8             | 75
-- 9             | 85
-- 10            | 89
-- 11            | 91
-- 12            | 93
-- 13            | 94
-- 14            | 194
-- 15            | 195
-- ... (17 rows in total)

-- Problem 3: Course total of marks.
-- Solution:
SELECT course_id, student_id, SUM(marks) OVER(PARTITION BY course_id) AS v FROM enrollments ORDER BY course_id, student_id;
-- Result:
-- course_id | student_id | v
-- ----------+------------+----
-- 1         | 1          | 410
-- 1         | 2          | 410
-- 1         | 3          | 410
-- 1         | 4          | 410
-- 1         | 6          | 410
-- 2         | 1          | 252
-- 2         | 3          | 252
-- 2         | 4          | 252
-- 2         | 5          | 252
-- 3         | 2          | 201
-- 3         | 3          | 201
-- 3         | 5          | 201

-- Problem 4: Customer order total over time.
-- Solution:
SELECT customer_id, order_date, SUM(order_id) OVER(PARTITION BY customer_id ORDER BY order_date) AS v FROM orders ORDER BY customer_id, order_date;
-- Result:
-- customer_id | order_date | v
-- ------------+------------+-----
-- 1           | 2025-01-12 | 1001
-- 1           | 2025-02-18 | 2005
-- 1           | 2025-05-09 | 3014
-- 2           | 2025-01-25 | 1002
-- 2           | 2025-04-02 | 2009
-- 3           | 2025-02-03 | 1003
-- 3           | 2025-06-27 | 2015
-- 4           | 2025-03-07 | 1005
-- 5           | 2025-03-15 | 1006
-- 5           | 2025-06-14 | 2017
-- 6           | 2025-04-22 | 1008
-- 7           | 2025-05-30 | 1010

-- Problem 5: City total of salary.
-- Solution:
SELECT city, employee_name, SUM(salary) OVER(PARTITION BY city) AS v FROM employees ORDER BY city, employee_id;
-- Result:
-- city      | employee_name | v
-- ----------+---------------+----------
-- NULL      | Meera Das     | 60000.00
-- Anantapur | Kamal Basha   | 70000.00
-- Bengaluru | Anita Rao     | 277000.00
-- Bengaluru | Rahul Sharma  | 277000.00
-- Bengaluru | Divya Menon   | 277000.00
-- Chennai   | Sneha Iyer    | 133000.00
-- Chennai   | Suresh Kumar  | 133000.00
-- Delhi     | Neha Gupta    | 50000.00
-- Hyderabad | Priya Nair    | 150000.00
-- Hyderabad | Arjun Reddy   | 150000.00
-- Mumbai    | Vikram Singh  | 145000.00
-- Mumbai    | Farhan Ali    | 145000.00
