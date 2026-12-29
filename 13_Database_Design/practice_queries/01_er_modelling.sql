-- Practice: Database Design and ER Diagrams  (13_Database_Design)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: List columns of the orders table from information_schema.
-- Solution:
SELECT column_name, data_type FROM information_schema.columns WHERE table_schema='sql_journey' AND table_name='orders' ORDER BY ordinal_position;
-- Result:
-- COLUMN_NAME | DATA_TYPE
-- ------------+----------
-- order_id    | int
-- customer_id | int
-- order_date  | date
-- status      | varchar
