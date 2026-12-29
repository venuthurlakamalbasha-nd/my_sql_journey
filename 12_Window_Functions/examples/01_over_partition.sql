-- OVER(), PARTITION BY and ORDER BY  (12_Window_Functions)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 01: Empty OVER()
-- Topic: OVER(), PARTITION BY and ORDER BY
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To show detail and summary side by side.

-- Syntax:
-- function() OVER (PARTITION BY col ORDER BY col [frame])

-- Query:
SELECT employee_name, salary, SUM(salary) OVER() AS company_total FROM employees ORDER BY employee_id LIMIT 5;

-- Expected Output:
-- employee_name | salary    | company_total
-- --------------+-----------+--------------
-- Anita Rao     | 120000.00 | 885000.00
-- Rahul Sharma  | 85000.00  | 885000.00
-- Kamal Basha   | 70000.00  | 885000.00
-- Priya Nair    | 65000.00  | 885000.00
-- Vikram Singh  | 90000.00  | 885000.00
--

-- Explanation:
-- The window is the whole table (computed before LIMIT).

-- ==================================================
-- Program 02: PARTITION BY
-- Topic: OVER(), PARTITION BY and ORDER BY
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To show detail and summary side by side.

-- Syntax:
-- function() OVER (PARTITION BY col ORDER BY col [frame])

-- Query:
SELECT employee_name, department_id, ROUND(AVG(salary) OVER(PARTITION BY department_id),2) AS dept_avg FROM employees ORDER BY department_id, employee_id;

-- Expected Output:
-- employee_name | department_id | dept_avg
-- --------------+---------------+---------
-- Neha Gupta    | NULL          | 50000.00
-- Anita Rao     | 1             | 92000.00
-- Rahul Sharma  | 1             | 92000.00
-- Arjun Reddy   | 1             | 92000.00
-- Suresh Kumar  | 1             | 92000.00
-- Kamal Basha   | 2             | 69000.00
-- Priya Nair    | 2             | 69000.00
-- Divya Menon   | 2             | 69000.00
-- Vikram Singh  | 3             | 66666.67
-- Sneha Iyer    | 3             | 66666.67
-- Farhan Ali    | 3             | 66666.67
-- Meera Das     | 4             | 60000.00
--

-- Explanation:
-- One average per department, repeated on each row.

-- ==================================================
-- Program 03: ORDER BY inside OVER
-- Topic: OVER(), PARTITION BY and ORDER BY
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To show detail and summary side by side.

-- Syntax:
-- function() OVER (PARTITION BY col ORDER BY col [frame])

-- Query:
SELECT employee_name, hire_date, COUNT(*) OVER(ORDER BY hire_date) AS hired_so_far FROM employees ORDER BY hire_date;

-- Expected Output:
-- employee_name | hire_date  | hired_so_far
-- --------------+------------+-------------
-- Anita Rao     | 2019-03-15 | 1
-- Vikram Singh  | 2020-05-25 | 2
-- Rahul Sharma  | 2021-07-01 | 3
-- Meera Das     | 2021-09-30 | 4
-- Arjun Reddy   | 2022-02-14 | 5
-- Priya Nair    | 2022-11-20 | 6
-- Kamal Basha   | 2023-01-10 | 7
-- Sneha Iyer    | 2023-06-05 | 8
-- Suresh Kumar  | 2023-08-21 | 9
-- Farhan Ali    | 2024-01-08 | 10
-- Divya Menon   | 2024-03-18 | 11
-- Neha Gupta    | 2024-07-01 | 12
--

-- Explanation:
-- Ordering turns the aggregate into a cumulative one.
