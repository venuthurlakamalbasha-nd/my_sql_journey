-- Date and Time Functions  (06_SQL_Functions)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 13: Current date and time
-- Topic: Date and Time Functions
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Most business data is analysed over time.

-- Syntax:
-- NOW() CURDATE() CURTIME() DATE(dt) YEAR(d) MONTH(d) DAY(d)
-- DATEDIFF(end,start)  DATE_ADD(d, INTERVAL n unit)  DATE_SUB(d, INTERVAL n unit)  EXTRACT(unit FROM d)

-- Query:
SELECT NOW() AS date_and_time, CURDATE() AS today, CURTIME() AS time_now;

-- Sample output (varies by run time):
-- date_and_time       | today      | time_now
-- --------------------+------------+---------
-- 2026-12-25 08:52:34 | 2026-12-25 | 8:52:34
--

-- Explanation:
-- Depends on the server clock and time zone.

-- ==================================================
-- Program 14: Parts of a date
-- Topic: Date and Time Functions
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Most business data is analysed over time.

-- Syntax:
-- NOW() CURDATE() CURTIME() DATE(dt) YEAR(d) MONTH(d) DAY(d)
-- DATEDIFF(end,start)  DATE_ADD(d, INTERVAL n unit)  DATE_SUB(d, INTERVAL n unit)  EXTRACT(unit FROM d)

-- Query:
SELECT DATE('2025-03-15 14:30:00') AS date_part, YEAR('2025-03-15') AS y, MONTH('2025-03-15') AS m, DAY('2025-03-15') AS d, EXTRACT(QUARTER FROM '2025-03-15') AS q;

-- Expected Output:
-- date_part  | y    | m | d  | q
-- -----------+------+---+----+--
-- 2025-03-15 | 2025 | 3 | 15 | 1
--

-- Explanation:
-- Splits a date into pieces.

-- ==================================================
-- Program 15: DATEDIFF
-- Topic: Date and Time Functions
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Most business data is analysed over time.

-- Syntax:
-- NOW() CURDATE() CURTIME() DATE(dt) YEAR(d) MONTH(d) DAY(d)
-- DATEDIFF(end,start)  DATE_ADD(d, INTERVAL n unit)  DATE_SUB(d, INTERVAL n unit)  EXTRACT(unit FROM d)

-- Query:
SELECT employee_name, DATEDIFF('2025-01-01', hire_date) AS days_worked FROM employees ORDER BY days_worked DESC, employee_id LIMIT 4;

-- Expected Output:
-- employee_name | days_worked
-- --------------+------------
-- Anita Rao     | 2119
-- Vikram Singh  | 1682
-- Rahul Sharma  | 1280
-- Meera Das     | 1189
--

-- Explanation:
-- A fixed date keeps the result repeatable.

-- ==================================================
-- Program 16: DATE_ADD and DATE_SUB
-- Topic: Date and Time Functions
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Most business data is analysed over time.

-- Syntax:
-- NOW() CURDATE() CURTIME() DATE(dt) YEAR(d) MONTH(d) DAY(d)
-- DATEDIFF(end,start)  DATE_ADD(d, INTERVAL n unit)  DATE_SUB(d, INTERVAL n unit)  EXTRACT(unit FROM d)

-- Query:
SELECT order_id, order_date, DATE_ADD(order_date, INTERVAL 7 DAY) AS due_date, DATE_SUB(order_date, INTERVAL 1 MONTH) AS month_before FROM orders WHERE order_id<=1003 ORDER BY order_id;

-- Expected Output:
-- order_id | order_date | due_date   | month_before
-- ---------+------------+------------+-------------
-- 1001     | 2025-01-12 | 2025-01-19 | 2024-12-12
-- 1002     | 2025-01-25 | 2025-02-01 | 2024-12-25
-- 1003     | 2025-02-03 | 2025-02-10 | 2025-01-03
--

-- Explanation:
-- Adds or subtracts intervals.

-- ==================================================
-- Program 17: Full years of service
-- Topic: Date and Time Functions
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Most business data is analysed over time.

-- Syntax:
-- NOW() CURDATE() CURTIME() DATE(dt) YEAR(d) MONTH(d) DAY(d)
-- DATEDIFF(end,start)  DATE_ADD(d, INTERVAL n unit)  DATE_SUB(d, INTERVAL n unit)  EXTRACT(unit FROM d)

-- Query:
SELECT employee_name, TIMESTAMPDIFF(YEAR, hire_date, '2025-01-01') AS years FROM employees ORDER BY years DESC, employee_id LIMIT 3;

-- Expected Output:
-- employee_name | years
-- --------------+------
-- Anita Rao     | 5
-- Vikram Singh  | 4
-- Rahul Sharma  | 3
--

-- Explanation:
-- `TIMESTAMPDIFF` counts complete units.

-- ==================================================
-- Program 18: Formatting
-- Topic: Date and Time Functions
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Most business data is analysed over time.

-- Syntax:
-- NOW() CURDATE() CURTIME() DATE(dt) YEAR(d) MONTH(d) DAY(d)
-- DATEDIFF(end,start)  DATE_ADD(d, INTERVAL n unit)  DATE_SUB(d, INTERVAL n unit)  EXTRACT(unit FROM d)

-- Query:
SELECT DATE_FORMAT('2025-03-15','%d %b %Y') AS pretty, DATE_FORMAT('2025-03-15','%Y-%m') AS month_key;

-- Expected Output:
-- pretty      | month_key
-- ------------+----------
-- 15 Mar 2025 | 2025-03
--

-- Explanation:
-- Useful for report labels.
