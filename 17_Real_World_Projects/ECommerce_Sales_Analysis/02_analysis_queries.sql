-- E-Commerce Sales Analysis: analysis queries. Run 01_schema_and_data.sql first.
USE proj_ecommerce;

-- ==================================================
-- Task 01: Total revenue
-- Topic: E-Commerce Sales Analysis
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Cancelled orders are excluded.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT SUM(d.quantity*d.unit_price) AS total_revenue FROM orders o JOIN order_details d USING(order_id) WHERE o.status='Completed';

-- Expected Output:
-- total_revenue
-- -------------
-- 93800

-- Explanation:
-- Cancelled orders are excluded.

-- ==================================================
-- Task 02: Top-selling products
-- Topic: E-Commerce Sales Analysis
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Ranks by units, then revenue.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT p.product_name, SUM(d.quantity) AS units, SUM(d.quantity*d.unit_price) AS revenue FROM products p JOIN order_details d USING(product_id) JOIN orders o USING(order_id) WHERE o.status='Completed' GROUP BY p.product_id, p.product_name ORDER BY units DESC, revenue DESC LIMIT 3;

-- Expected Output:
-- product_name | units | revenue
-- -------------+-------+--------
-- Water Bottle | 16    | 6200
-- T-Shirt      | 10    | 6000
-- Smartphone   | 3     | 53500

-- Explanation:
-- Ranks by units, then revenue.

-- ==================================================
-- Task 03: Monthly sales
-- Topic: E-Commerce Sales Analysis
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: COUNT(DISTINCT) avoids counting order lines as orders.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month, COUNT(DISTINCT o.order_id) AS orders_count, SUM(d.quantity*d.unit_price) AS revenue FROM orders o JOIN order_details d USING(order_id) WHERE o.status='Completed' GROUP BY sales_month ORDER BY sales_month;

-- Expected Output:
-- sales_month | orders_count | revenue
-- ------------+--------------+--------
-- 2025-01     | 2            | 26500
-- 2025-02     | 2            | 8600
-- 2025-03     | 2            | 23500
-- 2025-04     | 2            | 21000
-- 2025-05     | 2            | 11600
-- 2025-06     | 1            | 2600

-- Explanation:
-- COUNT(DISTINCT) avoids counting order lines as orders.

-- ==================================================
-- Task 04: Customer purchase history
-- Topic: E-Commerce Sales Analysis
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: All purchases of customer 1.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT c.customer_name, o.order_id, o.order_date, p.product_name, d.quantity, d.quantity*d.unit_price AS amount FROM customers c JOIN orders o USING(customer_id) JOIN order_details d USING(order_id) JOIN products p USING(product_id) WHERE c.customer_id=1 AND o.status='Completed' ORDER BY o.order_date, p.product_name;

-- Expected Output:
-- customer_name | order_id | order_date | product_name  | quantity | amount
-- --------------+----------+------------+---------------+----------+-------
-- Aditi         | 501      | 2025-01-05 | Headphones    | 1        | 2500
-- Aditi         | 501      | 2025-01-05 | Smartphone    | 1        | 18000
-- Aditi         | 504      | 2025-02-20 | T-Shirt       | 5        | 3000
-- Aditi         | 508      | 2025-04-10 | Running Shoes | 1        | 3000

-- Explanation:
-- All purchases of customer 1.

-- ==================================================
-- Task 05: Repeat customers
-- Topic: E-Commerce Sales Analysis
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: HAVING keeps customers with two or more orders.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT c.customer_name, COUNT(*) AS completed_orders FROM customers c JOIN orders o USING(customer_id) WHERE o.status='Completed' GROUP BY c.customer_id, c.customer_name HAVING COUNT(*)>1 ORDER BY completed_orders DESC, c.customer_name;

-- Expected Output:
-- customer_name | completed_orders
-- --------------+-----------------
-- Aditi         | 3
-- Bilal         | 2
-- Carol         | 2
-- Elina         | 2

-- Explanation:
-- HAVING keeps customers with two or more orders.

-- ==================================================
-- Task 06: Highest-value customers
-- Topic: E-Commerce Sales Analysis
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Top three by completed spend.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT c.customer_name, SUM(d.quantity*d.unit_price) AS total_spend FROM customers c JOIN orders o USING(customer_id) JOIN order_details d USING(order_id) WHERE o.status='Completed' GROUP BY c.customer_id, c.customer_name ORDER BY total_spend DESC LIMIT 3;

-- Expected Output:
-- customer_name | total_spend
-- --------------+------------
-- Aditi         | 26500
-- Elina         | 25300
-- Carol         | 23600

-- Explanation:
-- Top three by completed spend.

-- ==================================================
-- Task 07: Product category performance
-- Topic: E-Commerce Sales Analysis
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: A window over grouped totals gives each share.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT p.category, SUM(d.quantity) AS units, SUM(d.quantity*d.unit_price) AS revenue, ROUND(100*SUM(d.quantity*d.unit_price)/SUM(SUM(d.quantity*d.unit_price)) OVER (),2) AS revenue_pct FROM products p JOIN order_details d USING(product_id) JOIN orders o USING(order_id) WHERE o.status='Completed' GROUP BY p.category ORDER BY revenue DESC;

-- Expected Output:
-- category    | units | revenue | revenue_pct
-- ------------+-------+---------+------------
-- Electronics | 6     | 60800   | 64.82
-- Home        | 19    | 18000   | 19.19
-- Fashion     | 13    | 15000   | 15.99

-- Explanation:
-- A window over grouped totals gives each share.

-- ==================================================
-- Task 08: Monthly growth
-- Topic: E-Commerce Sales Analysis
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Growth against the previous month.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
WITH m AS (SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month, SUM(d.quantity*d.unit_price) AS revenue FROM orders o JOIN order_details d USING(order_id) WHERE o.status='Completed' GROUP BY sales_month) SELECT sales_month, revenue, ROUND(100*(revenue-LAG(revenue) OVER (ORDER BY sales_month))/LAG(revenue) OVER (ORDER BY sales_month),2) AS growth_pct FROM m ORDER BY sales_month;

-- Expected Output:
-- sales_month | revenue | growth_pct
-- ------------+---------+-----------
-- 2025-01     | 26500   | NULL
-- 2025-02     | 8600    | -67.55
-- 2025-03     | 23500   | 173.26
-- 2025-04     | 21000   | -10.64
-- 2025-05     | 11600   | -44.76
-- 2025-06     | 2600    | -77.59

-- Explanation:
-- Growth against the previous month.

-- ==================================================
-- Task 09: Revenue ranking
-- Topic: E-Commerce Sales Analysis
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Ranks every sold product.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT p.product_name, SUM(d.quantity*d.unit_price) AS revenue, RANK() OVER (ORDER BY SUM(d.quantity*d.unit_price) DESC) AS revenue_rank FROM products p JOIN order_details d USING(product_id) JOIN orders o USING(order_id) WHERE o.status='Completed' GROUP BY p.product_id, p.product_name ORDER BY revenue_rank;

-- Expected Output:
-- product_name  | revenue | revenue_rank
-- --------------+---------+-------------
-- Smartphone    | 53500   | 1
-- Mixer Grinder | 11800   | 2
-- Running Shoes | 9000    | 3
-- Headphones    | 7300    | 4
-- Water Bottle  | 6200    | 5
-- T-Shirt       | 6000    | 6

-- Explanation:
-- Ranks every sold product.

-- ==================================================
-- Task 10: Unpaid completed orders
-- Topic: E-Commerce Sales Analysis
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Reconciles orders with payments.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT o.order_id, c.customer_name, SUM(d.quantity*d.unit_price) AS amount_due FROM orders o JOIN customers c USING(customer_id) JOIN order_details d USING(order_id) WHERE o.status='Completed' AND NOT EXISTS (SELECT 1 FROM payments p WHERE p.order_id=o.order_id) GROUP BY o.order_id, c.customer_name ORDER BY o.order_id;

-- Expected Output:
-- order_id | customer_name | amount_due
-- ---------+---------------+-----------
-- 512      | Dev           | 2600

-- Explanation:
-- Reconciles orders with payments.
