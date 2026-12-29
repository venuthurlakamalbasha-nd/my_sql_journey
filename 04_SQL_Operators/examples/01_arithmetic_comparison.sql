-- Arithmetic and Comparison Operators  (04_SQL_Operators)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 01: Stock value
-- Topic: Arithmetic and Comparison Operators
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To compute values and to choose rows.

-- Syntax:
-- SELECT col1 * col2 AS result FROM t WHERE col3 >= value;

-- Query:
SELECT product_name, price * stock AS stock_value FROM products ORDER BY stock_value DESC, product_name;

-- Expected Output:
-- product_name | stock_value
-- -------------+------------
-- Laptop       | 825000.00
-- Monitor      | 350000.00
-- Office Chair | 225000.00
-- Keyboard     | 144000.00
-- Desk         | 120000.00
-- Mouse        | 120000.00
-- Notebook     | 40000.00
-- Pen Pack     | 0.00
--

-- Explanation:
-- Multiplies two columns per row.

-- ==================================================
-- Program 02: Discounted price
-- Topic: Arithmetic and Comparison Operators
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To compute values and to choose rows.

-- Syntax:
-- SELECT col1 * col2 AS result FROM t WHERE col3 >= value;

-- Query:
SELECT product_name, price, ROUND(price - price*0.10, 2) AS sale_price FROM products WHERE category='Electronics' ORDER BY price;

-- Expected Output:
-- product_name | price    | sale_price
-- -------------+----------+-----------
-- Mouse        | 600.00   | 540.00
-- Keyboard     | 1200.00  | 1080.00
-- Monitor      | 14000.00 | 12600.00
-- Laptop       | 55000.00 | 49500.00
--

-- Explanation:
-- 10% off electronics.

-- ==================================================
-- Program 03: Division, remainder and division by zero
-- Topic: Arithmetic and Comparison Operators
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To compute values and to choose rows.

-- Syntax:
-- SELECT col1 * col2 AS result FROM t WHERE col3 >= value;

-- Query:
SELECT 17/5 AS divide, 17 DIV 5 AS int_divide, 17 % 5 AS remainder, 10/0 AS by_zero;

-- Expected Output:
-- divide | int_divide | remainder | by_zero
-- -------+------------+-----------+--------
-- 3.4000 | 3          | 2         | NULL
--

-- Explanation:
-- `DIV` drops the fraction; dividing by zero gives NULL.

-- ==================================================
-- Program 04: Greater than
-- Topic: Arithmetic and Comparison Operators
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To compute values and to choose rows.

-- Syntax:
-- SELECT col1 * col2 AS result FROM t WHERE col3 >= value;

-- Query:
SELECT product_name, price FROM products WHERE price > 10000 ORDER BY price;

-- Expected Output:
-- product_name | price
-- -------------+---------
-- Desk         | 12000.00
-- Monitor      | 14000.00
-- Laptop       | 55000.00
--

-- Explanation:
-- Strictly above 10000.

-- ==================================================
-- Program 05: Not equal
-- Topic: Arithmetic and Comparison Operators
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To compute values and to choose rows.

-- Syntax:
-- SELECT col1 * col2 AS result FROM t WHERE col3 >= value;

-- Query:
SELECT product_name, category FROM products WHERE category <> 'Electronics' ORDER BY product_id;

-- Expected Output:
-- product_name | category
-- -------------+-----------
-- Office Chair | Furniture
-- Desk         | Furniture
-- Notebook     | Stationery
-- Pen Pack     | Stationery
--

-- Explanation:
-- All other categories.

-- ==================================================
-- Program 06: Comparing with NULL
-- Topic: Arithmetic and Comparison Operators
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To compute values and to choose rows.

-- Syntax:
-- SELECT col1 * col2 AS result FROM t WHERE col3 >= value;

-- Query:
SELECT NULL = NULL AS equals_result, NULL <=> NULL AS null_safe_result;

-- Expected Output:
-- equals_result | null_safe_result
-- --------------+-----------------
-- NULL          | 1
--

-- Explanation:
-- Ordinary `=` with NULL is unknown (NULL); `<=>` returns 1.
