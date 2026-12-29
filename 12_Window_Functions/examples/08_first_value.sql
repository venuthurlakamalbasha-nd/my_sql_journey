-- FIRST_VALUE()  (12_Window_Functions)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 22: Highest paid in department
-- Topic: FIRST_VALUE()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To compare every row with the first one.

-- Syntax:
-- FIRST_VALUE(col) OVER (PARTITION BY g ORDER BY c)

-- Query:
SELECT department_id, employee_name, salary, FIRST_VALUE(employee_name) OVER(PARTITION BY department_id ORDER BY salary DESC, employee_id) AS highest_paid FROM employees ORDER BY department_id, salary DESC, employee_id;

-- Expected Output:
-- department_id | employee_name | salary    | highest_paid
-- --------------+---------------+-----------+-------------
-- NULL          | Neha Gupta    | 50000.00  | Neha Gupta
-- 1             | Anita Rao     | 120000.00 | Anita Rao
-- 1             | Rahul Sharma  | 85000.00  | Anita Rao
-- 1             | Arjun Reddy   | 85000.00  | Anita Rao
-- 1             | Suresh Kumar  | 78000.00  | Anita Rao
-- 2             | Divya Menon   | 72000.00  | Divya Menon
-- 2             | Kamal Basha   | 70000.00  | Divya Menon
-- 2             | Priya Nair    | 65000.00  | Divya Menon
-- 3             | Vikram Singh  | 90000.00  | Vikram Singh
-- 3             | Sneha Iyer    | 55000.00  | Vikram Singh
-- 3             | Farhan Ali    | 55000.00  | Vikram Singh
-- 4             | Meera Das     | 60000.00  | Meera Das
--

-- Explanation:
-- The first row of the ordered partition.

-- ==================================================
-- Program 23: First or last hire overall
-- Topic: FIRST_VALUE()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To compare every row with the first one.

-- Syntax:
-- FIRST_VALUE(col) OVER (PARTITION BY g ORDER BY c)

-- Query:
SELECT employee_name, FIRST_VALUE(employee_name) OVER(ORDER BY hire_date) AS first_hired FROM employees ORDER BY employee_id LIMIT 4;

-- Expected Output:
-- employee_name | first_hired
-- --------------+------------
-- Anita Rao     | Anita Rao
-- Rahul Sharma  | Anita Rao
-- Kamal Basha   | Anita Rao
-- Priya Nair    | Anita Rao
--

-- Explanation:
-- Same value on every row.

-- ==================================================
-- Program 24: Difference from the top
-- Topic: FIRST_VALUE()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To compare every row with the first one.

-- Syntax:
-- FIRST_VALUE(col) OVER (PARTITION BY g ORDER BY c)

-- Query:
SELECT employee_name, FIRST_VALUE(salary) OVER(ORDER BY salary DESC)-salary AS behind_top FROM employees ORDER BY behind_top, employee_id;

-- Expected Output:
-- employee_name | behind_top
-- --------------+-----------
-- Anita Rao     | 0.00
-- Vikram Singh  | 30000.00
-- Rahul Sharma  | 35000.00
-- Arjun Reddy   | 35000.00
-- Suresh Kumar  | 42000.00
-- Divya Menon   | 48000.00
-- Kamal Basha   | 50000.00
-- Priya Nair    | 55000.00
-- Meera Das     | 60000.00
-- Sneha Iyer    | 65000.00
-- Farhan Ali    | 65000.00
-- Neha Gupta    | 70000.00
--

-- Explanation:
-- Gap to the highest salary.
