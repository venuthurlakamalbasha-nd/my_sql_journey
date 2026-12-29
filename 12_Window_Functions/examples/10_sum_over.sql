-- SUM() OVER()  (12_Window_Functions)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 28: Per partition
-- Topic: SUM() OVER()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To show a total beside detail rows or cumulatively.

-- Syntax:
-- SUM(col) OVER (PARTITION BY g ORDER BY c)

-- Query:
SELECT department_id, employee_name, SUM(salary) OVER(PARTITION BY department_id) AS dept_total FROM employees ORDER BY department_id, employee_id;

-- Expected Output:
-- department_id | employee_name | dept_total
-- --------------+---------------+-----------
-- NULL          | Neha Gupta    | 50000.00
-- 1             | Anita Rao     | 368000.00
-- 1             | Rahul Sharma  | 368000.00
-- 1             | Arjun Reddy   | 368000.00
-- 1             | Suresh Kumar  | 368000.00
-- 2             | Kamal Basha   | 207000.00
-- 2             | Priya Nair    | 207000.00
-- 2             | Divya Menon   | 207000.00
-- 3             | Vikram Singh  | 200000.00
-- 3             | Sneha Iyer    | 200000.00
-- 3             | Farhan Ali    | 200000.00
-- 4             | Meera Das     | 60000.00
--

-- Explanation:
-- Department-level figure on each row.

-- ==================================================
-- Program 29: Cumulative
-- Topic: SUM() OVER()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To show a total beside detail rows or cumulatively.

-- Syntax:
-- SUM(col) OVER (PARTITION BY g ORDER BY c)

-- Query:
SELECT employee_name, hire_date, SUM(salary) OVER(ORDER BY hire_date, employee_id) AS running_total FROM employees ORDER BY hire_date, employee_id;

-- Expected Output:
-- employee_name | hire_date  | running_total
-- --------------+------------+--------------
-- Anita Rao     | 2019-03-15 | 120000.00
-- Vikram Singh  | 2020-05-25 | 210000.00
-- Rahul Sharma  | 2021-07-01 | 295000.00
-- Meera Das     | 2021-09-30 | 355000.00
-- Arjun Reddy   | 2022-02-14 | 440000.00
-- Priya Nair    | 2022-11-20 | 505000.00
-- Kamal Basha   | 2023-01-10 | 575000.00
-- Sneha Iyer    | 2023-06-05 | 630000.00
-- Suresh Kumar  | 2023-08-21 | 708000.00
-- Farhan Ali    | 2024-01-08 | 763000.00
-- Divya Menon   | 2024-03-18 | 835000.00
-- Neha Gupta    | 2024-07-01 | 885000.00
--

-- Explanation:
-- Grows with each hire.

-- ==================================================
-- Program 30: Whole table
-- Topic: SUM() OVER()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To show a total beside detail rows or cumulatively.

-- Syntax:
-- SUM(col) OVER (PARTITION BY g ORDER BY c)

-- Query:
SELECT product_name, SUM(price) OVER() AS overall_total FROM products ORDER BY product_id;

-- Expected Output:
-- product_name | overall_total
-- -------------+--------------
-- Laptop       | 90530.00
-- Mouse        | 90530.00
-- Keyboard     | 90530.00
-- Office Chair | 90530.00
-- Desk         | 90530.00
-- Notebook     | 90530.00
-- Pen Pack     | 90530.00
-- Monitor      | 90530.00
--

-- Explanation:
-- One figure for all rows.
