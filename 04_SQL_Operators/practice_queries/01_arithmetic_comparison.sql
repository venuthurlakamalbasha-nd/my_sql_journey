-- Practice: Arithmetic and Comparison Operators  (04_SQL_Operators)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Products with fewer than 20 units.
-- Solution:
SELECT product_name, stock FROM products WHERE stock < 20 ORDER BY stock;
-- Result:
-- product_name | stock
-- -------------+------
-- Pen Pack     | 0
-- Desk         | 10
-- Laptop       | 15

-- Problem 2: Price including 18% tax.
-- Solution:
SELECT product_name, ROUND(price*1.18,2) AS with_tax FROM products ORDER BY product_id;
-- Result:
-- product_name | with_tax
-- -------------+---------
-- Laptop       | 64900.00
-- Mouse        | 708.00
-- Keyboard     | 1416.00
-- Office Chair | 8850.00
-- Desk         | 14160.00
-- Notebook     | 94.40
-- Pen Pack     | 177.00
-- Monitor      | 16520.00

-- Problem 3: Products priced exactly 600.
-- Solution:
SELECT product_name FROM products WHERE price = 600;
-- Result:
-- product_name
-- ------------
-- Mouse

-- Problem 4: Even product ids.
-- Solution:
SELECT product_id, product_name FROM products WHERE product_id % 2 = 0 ORDER BY product_id;
-- Result:
-- product_id | product_name
-- -----------+-------------
-- 102        | Mouse
-- 104        | Office Chair
-- 106        | Notebook
-- 108        | Monitor

-- Problem 5: Value of units in stock per product under 50000.
-- Solution:
SELECT product_name, price*stock AS v FROM products WHERE price*stock < 50000 ORDER BY v, product_name;
-- Result:
-- product_name | v
-- -------------+---------
-- Pen Pack     | 0.00
-- Notebook     | 40000.00
