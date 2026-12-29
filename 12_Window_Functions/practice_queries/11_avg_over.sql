-- Practice: AVG() OVER()  (12_Window_Functions)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Category average of price.
-- Solution:
SELECT category, product_name, ROUND(AVG(price) OVER(PARTITION BY category),2) AS v FROM products ORDER BY category, product_id;
-- Result:
-- category    | product_name | v
-- ------------+--------------+---------
-- Electronics | Laptop       | 17700.00
-- Electronics | Mouse        | 17700.00
-- Electronics | Keyboard     | 17700.00
-- Electronics | Monitor      | 17700.00
-- Furniture   | Office Chair | 9750.00
-- Furniture   | Desk         | 9750.00
-- Stationery  | Notebook     | 115.00
-- Stationery  | Pen Pack     | 115.00

-- Problem 2: Cumulative average of order item quantity.
-- Solution:
SELECT order_item_id, ROUND(AVG(quantity) OVER(ORDER BY order_item_id),2) AS v FROM order_items ORDER BY order_item_id;
-- Result:
-- order_item_id | v
-- --------------+------
-- 1             | 1.00
-- 2             | 1.50
-- 3             | 2.33
-- 4             | 14.25
-- 5             | 13.40
-- 6             | 12.00
-- 7             | 10.43
-- 8             | 9.38
-- 9             | 9.44
-- 10            | 8.90
-- 11            | 8.27
-- 12            | 7.75
-- 13            | 7.23
-- 14            | 13.86
-- 15            | 13.00
-- ... (17 rows in total)

-- Problem 3: Course average of marks.
-- Solution:
SELECT course_id, student_id, ROUND(AVG(marks) OVER(PARTITION BY course_id),2) AS v FROM enrollments ORDER BY course_id, student_id;
-- Result:
-- course_id | student_id | v
-- ----------+------------+------
-- 1         | 1          | 82.00
-- 1         | 2          | 82.00
-- 1         | 3          | 82.00
-- 1         | 4          | 82.00
-- 1         | 6          | 82.00
-- 2         | 1          | 84.00
-- 2         | 3          | 84.00
-- 2         | 4          | 84.00
-- 2         | 5          | 84.00
-- 3         | 2          | 67.00
-- 3         | 3          | 67.00
-- 3         | 5          | 67.00

-- Problem 4: Customer order average over time.
-- Solution:
SELECT customer_id, order_date, ROUND(AVG(order_id) OVER(PARTITION BY customer_id ORDER BY order_date),2) AS v FROM orders ORDER BY customer_id, order_date;
-- Result:
-- customer_id | order_date | v
-- ------------+------------+--------
-- 1           | 2025-01-12 | 1001.00
-- 1           | 2025-02-18 | 1002.50
-- 1           | 2025-05-09 | 1004.67
-- 2           | 2025-01-25 | 1002.00
-- 2           | 2025-04-02 | 1004.50
-- 3           | 2025-02-03 | 1003.00
-- 3           | 2025-06-27 | 1007.50
-- 4           | 2025-03-07 | 1005.00
-- 5           | 2025-03-15 | 1006.00
-- 5           | 2025-06-14 | 1008.50
-- 6           | 2025-04-22 | 1008.00
-- 7           | 2025-05-30 | 1010.00

-- Problem 5: City average of salary.
-- Solution:
SELECT city, employee_name, ROUND(AVG(salary) OVER(PARTITION BY city),2) AS v FROM employees ORDER BY city, employee_id;
-- Result:
-- city      | employee_name | v
-- ----------+---------------+---------
-- NULL      | Meera Das     | 60000.00
-- Anantapur | Kamal Basha   | 70000.00
-- Bengaluru | Anita Rao     | 92333.33
-- Bengaluru | Rahul Sharma  | 92333.33
-- Bengaluru | Divya Menon   | 92333.33
-- Chennai   | Sneha Iyer    | 66500.00
-- Chennai   | Suresh Kumar  | 66500.00
-- Delhi     | Neha Gupta    | 50000.00
-- Hyderabad | Priya Nair    | 75000.00
-- Hyderabad | Arjun Reddy   | 75000.00
-- Mumbai    | Vikram Singh  | 72500.00
-- Mumbai    | Farhan Ali    | 72500.00
