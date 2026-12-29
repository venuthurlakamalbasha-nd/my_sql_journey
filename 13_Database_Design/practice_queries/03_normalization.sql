-- Practice: Normalisation: 1NF, 2NF, 3NF, BCNF and Denormalisation  (13_Database_Design)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Why is order_items.unit_price not redundant with products.price? Show both for order 1006.
-- Solution:
SELECT p.product_name, i.unit_price, p.price AS current_price FROM order_items i JOIN products p USING(product_id) WHERE i.order_id=1006;
-- Result:
-- product_name | unit_price | current_price
-- -------------+------------+--------------
-- Laptop       | 54000.00   | 55000.00
