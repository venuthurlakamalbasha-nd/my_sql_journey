-- ORDER BY, ASC, DESC, LIMIT and OFFSET  (05_Filtering_And_Sorting)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 10: Sort by two columns
-- Topic: ORDER BY, ASC, DESC, LIMIT and OFFSET
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Top-N lists and pagination.

-- Syntax:
-- SELECT cols FROM t ORDER BY c1 DESC, c2 ASC LIMIT n OFFSET m;

-- Query:
SELECT employee_name, department_id, salary FROM employees ORDER BY department_id ASC, salary DESC, employee_name;

-- Expected Output:
-- employee_name | department_id | salary
-- --------------+---------------+----------
-- Neha Gupta    | NULL          | 50000.00
-- Anita Rao     | 1             | 120000.00
-- Arjun Reddy   | 1             | 85000.00
-- Rahul Sharma  | 1             | 85000.00
-- Suresh Kumar  | 1             | 78000.00
-- Divya Menon   | 2             | 72000.00
-- Kamal Basha   | 2             | 70000.00
-- Priya Nair    | 2             | 65000.00
-- Vikram Singh  | 3             | 90000.00
-- Farhan Ali    | 3             | 55000.00
-- Sneha Iyer    | 3             | 55000.00
-- Meera Das     | 4             | 60000.00
--

-- Explanation:
-- Department first, then highest salary. NULL sorts first in MySQL ascending order.

-- ==================================================
-- Program 11: NULLs last
-- Topic: ORDER BY, ASC, DESC, LIMIT and OFFSET
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Top-N lists and pagination.

-- Syntax:
-- SELECT cols FROM t ORDER BY c1 DESC, c2 ASC LIMIT n OFFSET m;

-- Query:
SELECT employee_name, city FROM employees ORDER BY city IS NULL, city, employee_name;

-- Expected Output:
-- employee_name | city
-- --------------+----------
-- Kamal Basha   | Anantapur
-- Anita Rao     | Bengaluru
-- Divya Menon   | Bengaluru
-- Rahul Sharma  | Bengaluru
-- Sneha Iyer    | Chennai
-- Suresh Kumar  | Chennai
-- Neha Gupta    | Delhi
-- Arjun Reddy   | Hyderabad
-- Priya Nair    | Hyderabad
-- Farhan Ali    | Mumbai
-- Vikram Singh  | Mumbai
-- Meera Das     | NULL
--

-- Explanation:
-- `city IS NULL` is 0 or 1, so NULL rows go to the end.

-- ==================================================
-- Program 12: Top 3
-- Topic: ORDER BY, ASC, DESC, LIMIT and OFFSET
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Top-N lists and pagination.

-- Syntax:
-- SELECT cols FROM t ORDER BY c1 DESC, c2 ASC LIMIT n OFFSET m;

-- Query:
SELECT employee_name, salary FROM employees ORDER BY salary DESC, employee_id LIMIT 3;

-- Expected Output:
-- employee_name | salary
-- --------------+----------
-- Anita Rao     | 120000.00
-- Vikram Singh  | 90000.00
-- Rahul Sharma  | 85000.00
--

-- Explanation:
-- The three highest salaries.

-- ==================================================
-- Program 13: Second page
-- Topic: ORDER BY, ASC, DESC, LIMIT and OFFSET
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Top-N lists and pagination.

-- Syntax:
-- SELECT cols FROM t ORDER BY c1 DESC, c2 ASC LIMIT n OFFSET m;

-- Query:
SELECT employee_id, employee_name FROM employees ORDER BY employee_id LIMIT 4 OFFSET 4;

-- Expected Output:
-- employee_id | employee_name
-- ------------+--------------
-- 5           | Vikram Singh
-- 6           | Sneha Iyer
-- 7           | Arjun Reddy
-- 8           | Meera Das
--

-- Explanation:
-- Rows 5 to 8.
