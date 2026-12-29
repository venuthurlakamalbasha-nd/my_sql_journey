-- CASE WHEN, COUNT and SUM with Conditions  (07_SQL_Aggregation)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 09: Salary bands
-- Topic: CASE WHEN, COUNT and SUM with Conditions
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To create categories and pivot-style reports in one pass.

-- Syntax:
-- CASE WHEN condition THEN value [WHEN ...] ELSE value END
-- SUM(CASE WHEN condition THEN 1 ELSE 0 END)

-- Query:
SELECT employee_name, salary, CASE WHEN salary >= 85000 THEN 'High' WHEN salary >= 60000 THEN 'Medium' ELSE 'Entry' END AS band FROM employees ORDER BY salary DESC, employee_id;

-- Expected Output:
-- employee_name | salary    | band
-- --------------+-----------+-------
-- Anita Rao     | 120000.00 | High
-- Vikram Singh  | 90000.00  | High
-- Rahul Sharma  | 85000.00  | High
-- Arjun Reddy   | 85000.00  | High
-- Suresh Kumar  | 78000.00  | Medium
-- Divya Menon   | 72000.00  | Medium
-- Kamal Basha   | 70000.00  | Medium
-- Priya Nair    | 65000.00  | Medium
-- Meera Das     | 60000.00  | Medium
-- Sneha Iyer    | 55000.00  | Entry
-- Farhan Ali    | 55000.00  | Entry
-- Neha Gupta    | 50000.00  | Entry
--

-- Explanation:
-- Checks run top to bottom.

-- ==================================================
-- Program 10: Count with conditions
-- Topic: CASE WHEN, COUNT and SUM with Conditions
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To create categories and pivot-style reports in one pass.

-- Syntax:
-- CASE WHEN condition THEN value [WHEN ...] ELSE value END
-- SUM(CASE WHEN condition THEN 1 ELSE 0 END)

-- Query:
SELECT COUNT(*) AS total, SUM(status='Delivered') AS delivered, COUNT(CASE WHEN status='Pending' THEN 1 END) AS pending, COUNT(CASE WHEN status='Cancelled' THEN 1 END) AS cancelled FROM orders;

-- Expected Output:
-- total | delivered | pending | cancelled
-- ------+-----------+---------+----------
-- 12    | 9         | 2       | 1
--

-- Explanation:
-- `SUM(status='Delivered')` is a MySQL shortcut; CASE is portable.

-- ==================================================
-- Program 11: Sum with conditions
-- Topic: CASE WHEN, COUNT and SUM with Conditions
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To create categories and pivot-style reports in one pass.

-- Syntax:
-- CASE WHEN condition THEN value [WHEN ...] ELSE value END
-- SUM(CASE WHEN condition THEN 1 ELSE 0 END)

-- Query:
SELECT department_id, SUM(CASE WHEN hire_date < '2022-01-01' THEN salary ELSE 0 END) AS senior_pay, SUM(CASE WHEN hire_date >= '2022-01-01' THEN salary ELSE 0 END) AS recent_pay FROM employees GROUP BY department_id ORDER BY department_id;

-- Expected Output:
-- department_id | senior_pay | recent_pay
-- --------------+------------+-----------
-- NULL          | 0.00       | 50000.00
-- 1             | 205000.00  | 163000.00
-- 2             | 0.00       | 207000.00
-- 3             | 90000.00   | 110000.00
-- 4             | 60000.00   | 0.00
--

-- Explanation:
-- Two totals side by side.

-- ==================================================
-- Program 12: Group by a CASE expression
-- Topic: CASE WHEN, COUNT and SUM with Conditions
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To create categories and pivot-style reports in one pass.

-- Syntax:
-- CASE WHEN condition THEN value [WHEN ...] ELSE value END
-- SUM(CASE WHEN condition THEN 1 ELSE 0 END)

-- Query:
SELECT CASE WHEN salary >= 70000 THEN '70k+' ELSE 'below 70k' END AS band, COUNT(*) AS n FROM employees GROUP BY band ORDER BY band;

-- Expected Output:
-- band      | n
-- ----------+--
-- 70k+      | 7
-- below 70k | 5
--

-- Explanation:
-- Groups by the computed label.
