-- Practice: NULL Functions: IFNULL, COALESCE, NULLIF  (06_SQL_Functions)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Show marks with 'Pending' when missing.
-- Solution:
SELECT enrollment_id, COALESCE(marks,'Pending') AS marks FROM enrollments ORDER BY enrollment_id;
-- Result:
-- enrollment_id | marks
-- --------------+--------
-- 1             | 88
-- 2             | 76
-- 3             | 95
-- 4             | 82
-- 5             | 67
-- 6             | 91
-- 7             | 74
-- 8             | 85
-- 9             | 88
-- 10            | 45
-- 11            | Pending
-- 12            | 72

-- Problem 2: Contact: email else city.
-- Solution:
SELECT customer_name, COALESCE(email,city) AS contact FROM customers ORDER BY customer_id;
-- Result:
-- customer_name | contact
-- --------------+-------------------
-- Asha Traders  | asha@example.com
-- Bharat Stores | bharat@example.com
-- Chitra Mart   | Chennai
-- Deepak Jain   | deepak@example.com
-- Esha Retail   | esha@example.com
-- Ganesh Rao    | ganesh@example.com
-- Harini S      | Chennai
-- Imran Khan    | imran@example.com

-- Problem 3: Make 'Cancelled' status NULL.
-- Solution:
SELECT order_id, NULLIF(status,'Cancelled') AS status FROM orders ORDER BY order_id LIMIT 6;
-- Result:
-- order_id | status
-- ---------+----------
-- 1001     | Delivered
-- 1002     | Delivered
-- 1003     | Delivered
-- 1004     | Delivered
-- 1005     | NULL
-- 1006     | Delivered
