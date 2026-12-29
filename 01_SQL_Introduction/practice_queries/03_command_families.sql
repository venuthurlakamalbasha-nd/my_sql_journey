-- Practice: Introduction to SQL Command Categories  (01_SQL_Introduction)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Create a table demo_city with one column, insert two cities, read them, drop it.
-- Solution:
DROP TABLE IF EXISTS demo_city;
CREATE TABLE demo_city (city VARCHAR(30));
INSERT INTO demo_city VALUES ('Pune'),('Delhi');
SELECT city FROM demo_city ORDER BY city;
DROP TABLE demo_city;
-- Result:
-- city
-- -----
-- Delhi
-- Pune
