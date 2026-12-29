-- COUNT() OVER()  (12_Window_Functions)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 34: Per partition
-- Topic: COUNT() OVER()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To show a count beside detail rows or cumulatively.

-- Syntax:
-- COUNT(col) OVER (PARTITION BY g ORDER BY c)

-- Query:
SELECT department_id, employee_name, COUNT(*) OVER(PARTITION BY department_id) AS dept_count FROM employees ORDER BY department_id, employee_id;

-- Expected Output:
-- department_id | employee_name | dept_count
-- --------------+---------------+-----------
-- NULL          | Neha Gupta    | 1
-- 1             | Anita Rao     | 4
-- 1             | Rahul Sharma  | 4
-- 1             | Arjun Reddy   | 4
-- 1             | Suresh Kumar  | 4
-- 2             | Kamal Basha   | 3
-- 2             | Priya Nair    | 3
-- 2             | Divya Menon   | 3
-- 3             | Vikram Singh  | 3
-- 3             | Sneha Iyer    | 3
-- 3             | Farhan Ali    | 3
-- 4             | Meera Das     | 1
--

-- Explanation:
-- Department-level figure on each row.

-- ==================================================
-- Program 35: Cumulative
-- Topic: COUNT() OVER()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To show a count beside detail rows or cumulatively.

-- Syntax:
-- COUNT(col) OVER (PARTITION BY g ORDER BY c)

-- Query:
SELECT employee_name, hire_date, COUNT(*) OVER(ORDER BY hire_date, employee_id) AS running_count FROM employees ORDER BY hire_date, employee_id;

-- Expected Output:
-- employee_name | hire_date  | running_count
-- --------------+------------+--------------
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
-- Grows with each hire.

-- ==================================================
-- Program 36: Whole table
-- Topic: COUNT() OVER()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To show a count beside detail rows or cumulatively.

-- Syntax:
-- COUNT(col) OVER (PARTITION BY g ORDER BY c)

-- Query:
SELECT product_name, COUNT(*) OVER() AS overall_count FROM products ORDER BY product_id;

-- Expected Output:
-- product_name | overall_count
-- -------------+--------------
-- Laptop       | 8
-- Mouse        | 8
-- Keyboard     | 8
-- Office Chair | 8
-- Desk         | 8
-- Notebook     | 8
-- Pen Pack     | 8
-- Monitor      | 8
--

-- Explanation:
-- One figure for all rows.
