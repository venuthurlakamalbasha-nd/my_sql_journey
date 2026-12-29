-- Aggregation with Joins: Business Reports  (07_SQL_Aggregation)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 13: Total sales by month
-- Topic: Aggregation with Joins: Business Reports
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- Real facts are spread over several tables.

-- Syntax:
-- SELECT key, SUM(qty*price) FROM a JOIN b ON ... WHERE ... GROUP BY key;

-- Query:
SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month, SUM(i.quantity*i.unit_price) AS revenue
FROM orders o JOIN order_items i ON i.order_id=o.order_id
WHERE o.status='Delivered' GROUP BY sales_month ORDER BY sales_month;

-- Expected Output:
-- sales_month | revenue
-- ------------+----------
-- 2025-01     | 86200.00
-- 2025-02     | 11500.00
-- 2025-03     | 108000.00
-- 2025-04     | 49100.00
-- 2025-05     | 55000.00
-- 2025-06     | 9300.00
--

-- Explanation:
-- One row per month.

-- ==================================================
-- Program 14: Customer-wise purchase totals
-- Topic: Aggregation with Joins: Business Reports
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- Real facts are spread over several tables.

-- Syntax:
-- SELECT key, SUM(qty*price) FROM a JOIN b ON ... WHERE ... GROUP BY key;

-- Query:
SELECT c.customer_name, SUM(i.quantity*i.unit_price) AS total_purchase
FROM customers c JOIN orders o ON o.customer_id=c.customer_id JOIN order_items i ON i.order_id=o.order_id
WHERE o.status='Delivered' GROUP BY c.customer_id, c.customer_name ORDER BY total_purchase DESC, c.customer_name;

-- Expected Output:
-- customer_name | total_purchase
-- --------------+---------------
-- Esha Retail   | 117300.00
-- Asha Traders  | 117200.00
-- Bharat Stores | 40100.00
-- Ganesh Rao    | 39000.00
-- Chitra Mart   | 5500.00
--

-- Explanation:
-- Grouping by id keeps two customers with one name apart.

-- ==================================================
-- Program 15: Product-wise revenue
-- Topic: Aggregation with Joins: Business Reports
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- Real facts are spread over several tables.

-- Syntax:
-- SELECT key, SUM(qty*price) FROM a JOIN b ON ... WHERE ... GROUP BY key;

-- Query:
SELECT p.product_name, SUM(i.quantity) AS units, SUM(i.quantity*i.unit_price) AS revenue
FROM products p JOIN order_items i ON i.product_id=p.product_id JOIN orders o ON o.order_id=i.order_id
WHERE o.status='Delivered' GROUP BY p.product_id, p.product_name ORDER BY revenue DESC;

-- Expected Output:
-- product_name | units | revenue
-- -------------+-------+----------
-- Laptop       | 4     | 218000.00
-- Office Chair | 7     | 52500.00
-- Desk         | 2     | 24000.00
-- Keyboard     | 9     | 10600.00
-- Mouse        | 15    | 8500.00
-- Notebook     | 50    | 4000.00
-- Pen Pack     | 10    | 1500.00
--

-- Explanation:
-- Unsold products are absent; use LEFT JOIN to include them.
