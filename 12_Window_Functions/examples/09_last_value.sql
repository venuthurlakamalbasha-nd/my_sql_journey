-- LAST_VALUE()  (12_Window_Functions)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 25: Lowest paid in department
-- Topic: LAST_VALUE()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To compare every row with the last one.

-- Syntax:
-- LAST_VALUE(col) OVER (PARTITION BY g ORDER BY c ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)

-- Query:
SELECT department_id, employee_name, salary, LAST_VALUE(employee_name) OVER(PARTITION BY department_id ORDER BY salary DESC, employee_id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS lowest_paid FROM employees ORDER BY department_id, salary DESC, employee_id;

-- Expected Output:
-- department_id | employee_name | salary    | lowest_paid
-- --------------+---------------+-----------+-------------
-- NULL          | Neha Gupta    | 50000.00  | Neha Gupta
-- 1             | Anita Rao     | 120000.00 | Suresh Kumar
-- 1             | Rahul Sharma  | 85000.00  | Suresh Kumar
-- 1             | Arjun Reddy   | 85000.00  | Suresh Kumar
-- 1             | Suresh Kumar  | 78000.00  | Suresh Kumar
-- 2             | Divya Menon   | 72000.00  | Priya Nair
-- 2             | Kamal Basha   | 70000.00  | Priya Nair
-- 2             | Priya Nair    | 65000.00  | Priya Nair
-- 3             | Vikram Singh  | 90000.00  | Farhan Ali
-- 3             | Sneha Iyer    | 55000.00  | Farhan Ali
-- 3             | Farhan Ali    | 55000.00  | Farhan Ali
-- 4             | Meera Das     | 60000.00  | Meera Das
--

-- Explanation:
-- The last row of the ordered partition.

-- ==================================================
-- Program 26: First or last hire overall
-- Topic: LAST_VALUE()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To compare every row with the last one.

-- Syntax:
-- LAST_VALUE(col) OVER (PARTITION BY g ORDER BY c ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)

-- Query:
SELECT employee_name, LAST_VALUE(employee_name) OVER(ORDER BY hire_date ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS last_hired FROM employees ORDER BY employee_id LIMIT 4;

-- Expected Output:
-- employee_name | last_hired
-- --------------+-----------
-- Anita Rao     | Neha Gupta
-- Rahul Sharma  | Neha Gupta
-- Kamal Basha   | Neha Gupta
-- Priya Nair    | Neha Gupta
--

-- Explanation:
-- Same value on every row.

-- ==================================================
-- Program 27: The default frame trap
-- Topic: LAST_VALUE()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To compare every row with the last one.

-- Syntax:
-- LAST_VALUE(col) OVER (PARTITION BY g ORDER BY c ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)

-- Query:
SELECT employee_name, salary, LAST_VALUE(salary) OVER(ORDER BY salary DESC) AS default_frame, LAST_VALUE(salary) OVER(ORDER BY salary DESC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS full_frame FROM employees ORDER BY salary DESC, employee_id;

-- Expected Output:
-- employee_name | salary    | default_frame | full_frame
-- --------------+-----------+---------------+-----------
-- Anita Rao     | 120000.00 | 120000.00     | 50000.00
-- Vikram Singh  | 90000.00  | 90000.00      | 50000.00
-- Rahul Sharma  | 85000.00  | 85000.00      | 50000.00
-- Arjun Reddy   | 85000.00  | 85000.00      | 50000.00
-- Suresh Kumar  | 78000.00  | 78000.00      | 50000.00
-- Divya Menon   | 72000.00  | 72000.00      | 50000.00
-- Kamal Basha   | 70000.00  | 70000.00      | 50000.00
-- Priya Nair    | 65000.00  | 65000.00      | 50000.00
-- Meera Das     | 60000.00  | 60000.00      | 50000.00
-- Sneha Iyer    | 55000.00  | 55000.00      | 50000.00
-- Farhan Ali    | 55000.00  | 55000.00      | 50000.00
-- Neha Gupta    | 50000.00  | 50000.00      | 50000.00
--

-- Explanation:
-- Default frame follows the current row.
