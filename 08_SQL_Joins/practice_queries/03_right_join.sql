-- Practice: RIGHT JOIN  (08_SQL_Joins)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Every customer via RIGHT JOIN with order counts.
-- Solution:
SELECT c.customer_name, COUNT(o.order_id) AS n FROM orders o RIGHT JOIN customers c USING(customer_id) GROUP BY c.customer_id, c.customer_name ORDER BY c.customer_id;
-- Result:
-- customer_name | n
-- --------------+--
-- Asha Traders  | 3
-- Bharat Stores | 2
-- Chitra Mart   | 2
-- Deepak Jain   | 1
-- Esha Retail   | 2
-- Ganesh Rao    | 1
-- Harini S      | 1
-- Imran Khan    | 0
