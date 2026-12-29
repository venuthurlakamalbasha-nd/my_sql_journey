-- Joining Three or More Tables, with Conditions and Aggregates  (08_SQL_Joins)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 19: Four-table invoice
-- Topic: Joining Three or More Tables, with Conditions and Aggregates
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- Normalised data is spread out.

-- Syntax:
-- SELECT cols FROM a JOIN b ON ... JOIN c ON ... WHERE ... GROUP BY ...;

-- Query:
SELECT c.customer_name, o.order_id, p.product_name, i.quantity, i.quantity*i.unit_price AS amount
FROM customers c JOIN orders o ON o.customer_id=c.customer_id JOIN order_items i ON i.order_id=o.order_id JOIN products p ON p.product_id=i.product_id
WHERE c.customer_id=1 ORDER BY o.order_id, p.product_name;

-- Expected Output:
-- customer_name | order_id | product_name | quantity | amount
-- --------------+----------+--------------+----------+---------
-- Asha Traders  | 1001     | Laptop       | 1        | 55000.00
-- Asha Traders  | 1001     | Mouse        | 2        | 1200.00
-- Asha Traders  | 1004     | Keyboard     | 5        | 6000.00
-- Asha Traders  | 1009     | Laptop       | 1        | 55000.00
--

-- Explanation:
-- Every line bought by one customer.

-- ==================================================
-- Program 20: Join with GROUP BY
-- Topic: Joining Three or More Tables, with Conditions and Aggregates
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- Normalised data is spread out.

-- Syntax:
-- SELECT cols FROM a JOIN b ON ... JOIN c ON ... WHERE ... GROUP BY ...;

-- Query:
SELECT d.department_name, COUNT(e.employee_id) AS staff, COALESCE(SUM(e.salary),0) AS payroll FROM departments d LEFT JOIN employees e ON e.department_id=d.department_id GROUP BY d.department_id, d.department_name ORDER BY payroll DESC;

-- Expected Output:
-- department_name | staff | payroll
-- ----------------+-------+----------
-- Engineering     | 4     | 368000.00
-- Data Analytics  | 3     | 207000.00
-- Sales           | 3     | 200000.00
-- Human Resources | 1     | 60000.00
-- Legal           | 0     | 0.00
--

-- Explanation:
-- `COUNT(column)` gives 0 for empty departments.

-- ==================================================
-- Program 21: Join with a non-equality condition
-- Topic: Joining Three or More Tables, with Conditions and Aggregates
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- Normalised data is spread out.

-- Syntax:
-- SELECT cols FROM a JOIN b ON ... JOIN c ON ... WHERE ... GROUP BY ...;

-- Query:
SELECT p1.product_name, p2.product_name AS cheaper_in_same_category FROM products p1 JOIN products p2 ON p2.category=p1.category AND p2.price<p1.price WHERE p1.category='Furniture' OR p1.category='Stationery' ORDER BY p1.product_id, p2.product_id;

-- Expected Output:
-- product_name | cheaper_in_same_category
-- -------------+-------------------------
-- Desk         | Office Chair
-- Pen Pack     | Notebook
--

-- Explanation:
-- Conditions are not limited to `=`.
