-- Running Total, Moving Average and Top N per Group  (12_Window_Functions)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 37: Running revenue
-- Topic: Running Total, Moving Average and Top N per Group
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Trend analysis and leaderboards.

-- Syntax:
-- SUM(x) OVER (ORDER BY d ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
-- AVG(x) OVER (ORDER BY d ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)

-- Query:
WITH m AS (SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS mth, SUM(i.quantity*i.unit_price) AS revenue FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY mth)
SELECT mth, revenue, SUM(revenue) OVER(ORDER BY mth ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total FROM m ORDER BY mth;

-- Expected Output:
-- mth     | revenue   | running_total
-- --------+-----------+--------------
-- 2025-01 | 86200.00  | 86200.00
-- 2025-02 | 11500.00  | 97700.00
-- 2025-03 | 108000.00 | 205700.00
-- 2025-04 | 49100.00  | 254800.00
-- 2025-05 | 55000.00  | 309800.00
-- 2025-06 | 9300.00   | 319100.00
--

-- Explanation:
-- Cumulative sum.

-- ==================================================
-- Program 38: 3-month moving average
-- Topic: Running Total, Moving Average and Top N per Group
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Trend analysis and leaderboards.

-- Syntax:
-- SUM(x) OVER (ORDER BY d ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
-- AVG(x) OVER (ORDER BY d ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)

-- Query:
WITH m AS (SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS mth, SUM(i.quantity*i.unit_price) AS revenue FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY mth)
SELECT mth, revenue, ROUND(AVG(revenue) OVER(ORDER BY mth ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2) AS moving_avg FROM m ORDER BY mth;

-- Expected Output:
-- mth     | revenue   | moving_avg
-- --------+-----------+-----------
-- 2025-01 | 86200.00  | 86200.00
-- 2025-02 | 11500.00  | 48850.00
-- 2025-03 | 108000.00 | 68566.67
-- 2025-04 | 49100.00  | 56200.00
-- 2025-05 | 55000.00  | 70700.00
-- 2025-06 | 9300.00   | 37800.00
--

-- Explanation:
-- The first two rows average fewer months.

-- ==================================================
-- Program 39: Top 2 salaries per department
-- Topic: Running Total, Moving Average and Top N per Group
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Trend analysis and leaderboards.

-- Syntax:
-- SUM(x) OVER (ORDER BY d ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
-- AVG(x) OVER (ORDER BY d ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)

-- Query:
WITH r AS (SELECT department_id, employee_name, salary, DENSE_RANK() OVER(PARTITION BY department_id ORDER BY salary DESC) AS rnk FROM employees)
SELECT * FROM r WHERE rnk<=2 ORDER BY department_id, rnk, employee_name;

-- Expected Output:
-- department_id | employee_name | salary    | rnk
-- --------------+---------------+-----------+----
-- NULL          | Neha Gupta    | 50000.00  | 1
-- 1             | Anita Rao     | 120000.00 | 1
-- 1             | Arjun Reddy   | 85000.00  | 2
-- 1             | Rahul Sharma  | 85000.00  | 2
-- 2             | Divya Menon   | 72000.00  | 1
-- 2             | Kamal Basha   | 70000.00  | 2
-- 3             | Vikram Singh  | 90000.00  | 1
-- 3             | Farhan Ali    | 55000.00  | 2
-- 3             | Sneha Iyer    | 55000.00  | 2
-- 4             | Meera Das     | 60000.00  | 1
--

-- Explanation:
-- Keeps ties.
