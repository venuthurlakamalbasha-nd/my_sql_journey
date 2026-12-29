-- LAG()  (12_Window_Functions)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 16: By hire date
-- Topic: LAG()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To compare a row with the one before it.

-- Syntax:
-- LAG(col, offset, default) OVER (PARTITION BY g ORDER BY c)

-- Query:
SELECT employee_name, hire_date, LAG(employee_name) OVER(ORDER BY hire_date) AS previous_hire FROM employees ORDER BY hire_date;

-- Expected Output:
-- employee_name | hire_date  | previous_hire
-- --------------+------------+--------------
-- Anita Rao     | 2019-03-15 | NULL
-- Vikram Singh  | 2020-05-25 | Anita Rao
-- Rahul Sharma  | 2021-07-01 | Vikram Singh
-- Meera Das     | 2021-09-30 | Rahul Sharma
-- Arjun Reddy   | 2022-02-14 | Meera Das
-- Priya Nair    | 2022-11-20 | Arjun Reddy
-- Kamal Basha   | 2023-01-10 | Priya Nair
-- Sneha Iyer    | 2023-06-05 | Kamal Basha
-- Suresh Kumar  | 2023-08-21 | Sneha Iyer
-- Farhan Ali    | 2024-01-08 | Suresh Kumar
-- Divya Menon   | 2024-03-18 | Farhan Ali
-- Neha Gupta    | 2024-07-01 | Divya Menon
--

-- Explanation:
-- Looks one row before.

-- ==================================================
-- Program 17: Monthly revenue change
-- Topic: LAG()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To compare a row with the one before it.

-- Syntax:
-- LAG(col, offset, default) OVER (PARTITION BY g ORDER BY c)

-- Query:
WITH m AS (SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS mth, SUM(i.quantity*i.unit_price) AS revenue FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY mth)
SELECT mth, revenue, LAG(revenue) OVER(ORDER BY mth) AS previous_month, revenue - LAG(revenue) OVER(ORDER BY mth) AS difference FROM m ORDER BY mth;

-- Expected Output:
-- mth     | revenue   | previous_month | difference
-- --------+-----------+----------------+-----------
-- 2025-01 | 86200.00  | NULL           | NULL
-- 2025-02 | 11500.00  | 86200.00       | -74700.00
-- 2025-03 | 108000.00 | 11500.00       | 96500.00
-- 2025-04 | 49100.00  | 108000.00      | -58900.00
-- 2025-05 | 55000.00  | 49100.00       | 5900.00
-- 2025-06 | 9300.00   | 55000.00       | -45700.00
--

-- Explanation:
-- Compares neighbouring months.

-- ==================================================
-- Program 18: Offset and default
-- Topic: LAG()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To compare a row with the one before it.

-- Syntax:
-- LAG(col, offset, default) OVER (PARTITION BY g ORDER BY c)

-- Query:
SELECT employee_name, salary, LAG(salary,2,0) OVER(ORDER BY salary, employee_id) AS two_rows_before FROM employees ORDER BY salary, employee_id;

-- Expected Output:
-- employee_name | salary    | two_rows_before
-- --------------+-----------+----------------
-- Neha Gupta    | 50000.00  | 0.00
-- Sneha Iyer    | 55000.00  | 0.00
-- Farhan Ali    | 55000.00  | 50000.00
-- Meera Das     | 60000.00  | 55000.00
-- Priya Nair    | 65000.00  | 55000.00
-- Kamal Basha   | 70000.00  | 60000.00
-- Divya Menon   | 72000.00  | 65000.00
-- Suresh Kumar  | 78000.00  | 70000.00
-- Rahul Sharma  | 85000.00  | 72000.00
-- Arjun Reddy   | 85000.00  | 78000.00
-- Vikram Singh  | 90000.00  | 85000.00
-- Anita Rao     | 120000.00 | 85000.00
--

-- Explanation:
-- Two rows away, 0 when none exists.
