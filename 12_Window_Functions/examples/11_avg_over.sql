-- AVG() OVER()  (12_Window_Functions)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 31: Per partition
-- Topic: AVG() OVER()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To show a average beside detail rows or cumulatively.

-- Syntax:
-- AVG(col) OVER (PARTITION BY g ORDER BY c)

-- Query:
SELECT department_id, employee_name, ROUND(AVG(salary) OVER(PARTITION BY department_id),2) AS dept_average FROM employees ORDER BY department_id, employee_id;

-- Expected Output:
-- department_id | employee_name | dept_average
-- --------------+---------------+-------------
-- NULL          | Neha Gupta    | 50000.00
-- 1             | Anita Rao     | 92000.00
-- 1             | Rahul Sharma  | 92000.00
-- 1             | Arjun Reddy   | 92000.00
-- 1             | Suresh Kumar  | 92000.00
-- 2             | Kamal Basha   | 69000.00
-- 2             | Priya Nair    | 69000.00
-- 2             | Divya Menon   | 69000.00
-- 3             | Vikram Singh  | 66666.67
-- 3             | Sneha Iyer    | 66666.67
-- 3             | Farhan Ali    | 66666.67
-- 4             | Meera Das     | 60000.00
--

-- Explanation:
-- Department-level figure on each row.

-- ==================================================
-- Program 32: Cumulative
-- Topic: AVG() OVER()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To show a average beside detail rows or cumulatively.

-- Syntax:
-- AVG(col) OVER (PARTITION BY g ORDER BY c)

-- Query:
SELECT employee_name, hire_date, ROUND(AVG(salary) OVER(ORDER BY hire_date, employee_id),2) AS running_average FROM employees ORDER BY hire_date, employee_id;

-- Expected Output:
-- employee_name | hire_date  | running_average
-- --------------+------------+----------------
-- Anita Rao     | 2019-03-15 | 120000.00
-- Vikram Singh  | 2020-05-25 | 105000.00
-- Rahul Sharma  | 2021-07-01 | 98333.33
-- Meera Das     | 2021-09-30 | 88750.00
-- Arjun Reddy   | 2022-02-14 | 88000.00
-- Priya Nair    | 2022-11-20 | 84166.67
-- Kamal Basha   | 2023-01-10 | 82142.86
-- Sneha Iyer    | 2023-06-05 | 78750.00
-- Suresh Kumar  | 2023-08-21 | 78666.67
-- Farhan Ali    | 2024-01-08 | 76300.00
-- Divya Menon   | 2024-03-18 | 75909.09
-- Neha Gupta    | 2024-07-01 | 73750.00
--

-- Explanation:
-- Grows with each hire.

-- ==================================================
-- Program 33: Whole table
-- Topic: AVG() OVER()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To show a average beside detail rows or cumulatively.

-- Syntax:
-- AVG(col) OVER (PARTITION BY g ORDER BY c)

-- Query:
SELECT product_name, ROUND(AVG(price) OVER(),2) AS overall_average FROM products ORDER BY product_id;

-- Expected Output:
-- product_name | overall_average
-- -------------+----------------
-- Laptop       | 11316.25
-- Mouse        | 11316.25
-- Keyboard     | 11316.25
-- Office Chair | 11316.25
-- Desk         | 11316.25
-- Notebook     | 11316.25
-- Pen Pack     | 11316.25
-- Monitor      | 11316.25
--

-- Explanation:
-- One figure for all rows.
