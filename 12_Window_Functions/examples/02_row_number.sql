-- ROW_NUMBER()  (12_Window_Functions)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 04: Company-wide numbering
-- Topic: ROW_NUMBER()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To pick exactly one row per group or paginate.

-- Syntax:
-- ROW_NUMBER() OVER (PARTITION BY g ORDER BY c)

-- Query:
SELECT ROW_NUMBER() OVER(ORDER BY salary DESC, employee_id) AS rn, employee_name, salary FROM employees ORDER BY rn;

-- Expected Output:
-- rn | employee_name | salary
-- ---+---------------+----------
-- 1  | Anita Rao     | 120000.00
-- 2  | Vikram Singh  | 90000.00
-- 3  | Rahul Sharma  | 85000.00
-- 4  | Arjun Reddy   | 85000.00
-- 5  | Suresh Kumar  | 78000.00
-- 6  | Divya Menon   | 72000.00
-- 7  | Kamal Basha   | 70000.00
-- 8  | Priya Nair    | 65000.00
-- 9  | Meera Das     | 60000.00
-- 10 | Sneha Iyer    | 55000.00
-- 11 | Farhan Ali    | 55000.00
-- 12 | Neha Gupta    | 50000.00
--

-- Explanation:
-- Unique numbers.

-- ==================================================
-- Program 05: Numbering per department
-- Topic: ROW_NUMBER()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To pick exactly one row per group or paginate.

-- Syntax:
-- ROW_NUMBER() OVER (PARTITION BY g ORDER BY c)

-- Query:
SELECT department_id, employee_name, ROW_NUMBER() OVER(PARTITION BY department_id ORDER BY hire_date) AS join_order FROM employees ORDER BY department_id, join_order;

-- Expected Output:
-- department_id | employee_name | join_order
-- --------------+---------------+-----------
-- NULL          | Neha Gupta    | 1
-- 1             | Anita Rao     | 1
-- 1             | Rahul Sharma  | 2
-- 1             | Arjun Reddy   | 3
-- 1             | Suresh Kumar  | 4
-- 2             | Priya Nair    | 1
-- 2             | Kamal Basha   | 2
-- 2             | Divya Menon   | 3
-- 3             | Vikram Singh  | 1
-- 3             | Sneha Iyer    | 2
-- 3             | Farhan Ali    | 3
-- 4             | Meera Das     | 1
--

-- Explanation:
-- Restarts in each department.

-- ==================================================
-- Program 06: Top earner per department
-- Topic: ROW_NUMBER()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To pick exactly one row per group or paginate.

-- Syntax:
-- ROW_NUMBER() OVER (PARTITION BY g ORDER BY c)

-- Query:
WITH r AS (SELECT department_id, employee_name, salary, ROW_NUMBER() OVER(PARTITION BY department_id ORDER BY salary DESC, employee_id) AS rn FROM employees)
SELECT department_id, employee_name, salary FROM r WHERE rn=1 ORDER BY department_id;

-- Expected Output:
-- department_id | employee_name | salary
-- --------------+---------------+----------
-- NULL          | Neha Gupta    | 50000.00
-- 1             | Anita Rao     | 120000.00
-- 2             | Divya Menon   | 72000.00
-- 3             | Vikram Singh  | 90000.00
-- 4             | Meera Das     | 60000.00
--

-- Explanation:
-- One row per department.
