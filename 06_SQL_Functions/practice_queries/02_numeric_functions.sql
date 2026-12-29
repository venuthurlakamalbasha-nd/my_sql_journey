-- Practice: Numeric Functions  (06_SQL_Functions)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Price per unit rounded to hundreds.
-- Solution:
SELECT product_name, ROUND(price,-2) AS approx FROM products ORDER BY product_id;
-- Result:
-- product_name | approx
-- -------------+-------
-- Laptop       | 55000
-- Mouse        | 600
-- Keyboard     | 1200
-- Office Chair | 7500
-- Desk         | 12000
-- Notebook     | 100
-- Pen Pack     | 200
-- Monitor      | 14000

-- Problem 2: Products with odd stock.
-- Solution:
SELECT product_name, stock FROM products WHERE MOD(stock,2)=1 ORDER BY product_id;
-- Result:
-- product_name | stock
-- -------------+------
-- Laptop       | 15
-- Monitor      | 25

-- Problem 3: Square root of each course's credits.
-- Solution:
SELECT course_name, ROUND(SQRT(credits),3) AS root FROM courses ORDER BY course_id;
-- Result:
-- course_name        | root
-- -------------------+------
-- SQL Fundamentals   | 1.732
-- Python Programming | 2.0
-- Statistics         | 1.732
-- Machine Learning   | 2.0
