-- Practice: Subqueries with INSERT, UPDATE and DELETE  (09_SQL_Subqueries)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Make a table of customers who ordered.
-- Solution:
DROP TABLE IF EXISTS demo_c;
CREATE TABLE demo_c AS SELECT customer_id, customer_name FROM customers WHERE customer_id IN (SELECT customer_id FROM orders);
SELECT * FROM demo_c ORDER BY customer_id;
DROP TABLE demo_c;
-- Result:
-- customer_id | customer_name
-- ------------+--------------
-- 1           | Asha Traders
-- 2           | Bharat Stores
-- 3           | Chitra Mart
-- 4           | Deepak Jain
-- 5           | Esha Retail
-- 6           | Ganesh Rao
-- 7           | Harini S
