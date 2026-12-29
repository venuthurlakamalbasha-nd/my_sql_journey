-- Numeric Functions  (06_SQL_Functions)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 09: ABS and MOD
-- Topic: Numeric Functions
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Rounding money, bucketing and calculations.

-- Syntax:
-- ABS(x) ROUND(x,d) CEIL(x) FLOOR(x) MOD(a,b) POWER(a,b) SQRT(x)

-- Query:
SELECT ABS(-25) AS absolute, MOD(17,5) AS remainder;

-- Expected Output:
-- absolute | remainder
-- ---------+----------
-- 25       | 2
--

-- Explanation:
-- Size without sign; remainder.

-- ==================================================
-- Program 10: ROUND, CEIL, FLOOR
-- Topic: Numeric Functions
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Rounding money, bucketing and calculations.

-- Syntax:
-- ABS(x) ROUND(x,d) CEIL(x) FLOOR(x) MOD(a,b) POWER(a,b) SQRT(x)

-- Query:
SELECT ROUND(123.456,2) AS r2, ROUND(123.456,-1) AS r_tens, CEIL(4.1) AS up, FLOOR(4.9) AS down, CEIL(-4.1) AS up_negative;

-- Expected Output:
-- r2     | r_tens | up | down | up_negative
-- -------+--------+----+------+------------
-- 123.46 | 120    | 5  | 4    | -4
--

-- Explanation:
-- Note that `CEIL(-4.1)` is -4.

-- ==================================================
-- Program 11: POWER and SQRT
-- Topic: Numeric Functions
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Rounding money, bucketing and calculations.

-- Syntax:
-- ABS(x) ROUND(x,d) CEIL(x) FLOOR(x) MOD(a,b) POWER(a,b) SQRT(x)

-- Query:
SELECT POWER(2,10) AS two_pow_10, SQRT(144) AS root;

-- Expected Output:
-- two_pow_10 | root
-- -----------+-----
-- 1024.0     | 12.0
--

-- Explanation:
-- Both return floating-point values.

-- ==================================================
-- Program 12: On real data
-- Topic: Numeric Functions
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Rounding money, bucketing and calculations.

-- Syntax:
-- ABS(x) ROUND(x,d) CEIL(x) FLOOR(x) MOD(a,b) POWER(a,b) SQRT(x)

-- Query:
SELECT product_name, price, ROUND(price/1000,1) AS price_in_thousands, CEIL(stock/12) AS boxes_of_12 FROM products ORDER BY product_id;

-- Expected Output:
-- product_name | price    | price_in_thousands | boxes_of_12
-- -------------+----------+--------------------+------------
-- Laptop       | 55000.00 | 55.0               | 2
-- Mouse        | 600.00   | 0.6                | 17
-- Keyboard     | 1200.00  | 1.2                | 10
-- Office Chair | 7500.00  | 7.5                | 3
-- Desk         | 12000.00 | 12.0               | 1
-- Notebook     | 80.00    | 0.1                | 42
-- Pen Pack     | 150.00   | 0.2                | 0
-- Monitor      | 14000.00 | 14.0               | 3
--

-- Explanation:
-- Boxes needed for current stock.
