-- Practice: UNION, UNION ALL and Combining Multiple Queries  (10_Set_Operations)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: All names of students and customers, labelled.
-- Solution:
SELECT student_name AS name,'student' AS type FROM students UNION ALL SELECT customer_name,'customer' FROM customers ORDER BY type,name;
-- Result:
-- name          | type
-- --------------+---------
-- Asha Traders  | customer
-- Bharat Stores | customer
-- Chitra Mart   | customer
-- Deepak Jain   | customer
-- Esha Retail   | customer
-- Ganesh Rao    | customer
-- Harini S      | customer
-- Imran Khan    | customer
-- Aarav         | student
-- Bhavya        | student
-- Charan        | student
-- Deepika       | student
-- Eshan         | student
-- Fathima       | student
-- Gokul         | student
