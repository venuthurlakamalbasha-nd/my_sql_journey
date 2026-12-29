-- NTILE()  (12_Window_Functions)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 13: Salary quartiles
-- Topic: NTILE()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Quartiles and segmentation.

-- Syntax:
-- NTILE(n) OVER (ORDER BY c)

-- Query:
SELECT employee_name, salary, NTILE(4) OVER(ORDER BY salary DESC, employee_id) AS quartile FROM employees ORDER BY quartile, salary DESC, employee_id;

-- Expected Output:
-- employee_name | salary    | quartile
-- --------------+-----------+---------
-- Anita Rao     | 120000.00 | 1
-- Vikram Singh  | 90000.00  | 1
-- Rahul Sharma  | 85000.00  | 1
-- Arjun Reddy   | 85000.00  | 2
-- Suresh Kumar  | 78000.00  | 2
-- Divya Menon   | 72000.00  | 2
-- Kamal Basha   | 70000.00  | 3
-- Priya Nair    | 65000.00  | 3
-- Meera Das     | 60000.00  | 3
-- Sneha Iyer    | 55000.00  | 4
-- Farhan Ali    | 55000.00  | 4
-- Neha Gupta    | 50000.00  | 4
--

-- Explanation:
-- 12 rows make 4 groups of 3.

-- ==================================================
-- Program 14: Uneven buckets
-- Topic: NTILE()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Quartiles and segmentation.

-- Syntax:
-- NTILE(n) OVER (ORDER BY c)

-- Query:
SELECT product_name, NTILE(3) OVER(ORDER BY price) AS bucket FROM products ORDER BY price;

-- Expected Output:
-- product_name | bucket
-- -------------+-------
-- Notebook     | 1
-- Pen Pack     | 1
-- Mouse        | 1
-- Keyboard     | 2
-- Office Chair | 2
-- Desk         | 2
-- Monitor      | 3
-- Laptop       | 3
--

-- Explanation:
-- 8 rows become 3, 3, 2.

-- ==================================================
-- Program 15: Bucket summary
-- Topic: NTILE()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Quartiles and segmentation.

-- Syntax:
-- NTILE(n) OVER (ORDER BY c)

-- Query:
WITH q AS (SELECT salary, NTILE(3) OVER(ORDER BY salary, employee_id) AS t FROM employees) SELECT t, MIN(salary) AS low, MAX(salary) AS high, COUNT(*) AS n FROM q GROUP BY t ORDER BY t;

-- Expected Output:
-- t | low      | high      | n
-- --+----------+-----------+--
-- 1 | 50000.00 | 60000.00  | 4
-- 2 | 65000.00 | 78000.00  | 4
-- 3 | 85000.00 | 120000.00 | 4
--

-- Explanation:
-- Range of each tier.
