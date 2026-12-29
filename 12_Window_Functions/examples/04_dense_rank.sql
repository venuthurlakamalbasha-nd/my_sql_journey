-- DENSE_RANK()  (12_Window_Functions)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 10: Rank salaries
-- Topic: DENSE_RANK()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Nth highest distinct value.

-- Syntax:
-- DENSE_RANK() OVER (PARTITION BY g ORDER BY c DESC)

-- Query:
SELECT employee_name, salary, DENSE_RANK() OVER(ORDER BY salary DESC) AS rnk FROM employees ORDER BY rnk, employee_id;

-- Expected Output:
-- employee_name | salary    | rnk
-- --------------+-----------+----
-- Anita Rao     | 120000.00 | 1
-- Vikram Singh  | 90000.00  | 2
-- Rahul Sharma  | 85000.00  | 3
-- Arjun Reddy   | 85000.00  | 3
-- Suresh Kumar  | 78000.00  | 4
-- Divya Menon   | 72000.00  | 5
-- Kamal Basha   | 70000.00  | 6
-- Priya Nair    | 65000.00  | 7
-- Meera Das     | 60000.00  | 8
-- Sneha Iyer    | 55000.00  | 9
-- Farhan Ali    | 55000.00  | 9
-- Neha Gupta    | 50000.00  | 10
--

-- Explanation:
-- Equal salaries share a rank.

-- ==================================================
-- Program 11: Compare the three ranking functions
-- Topic: DENSE_RANK()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Nth highest distinct value.

-- Syntax:
-- DENSE_RANK() OVER (PARTITION BY g ORDER BY c DESC)

-- Query:
SELECT employee_name, salary, ROW_NUMBER() OVER(ORDER BY salary DESC, employee_id) AS row_no, RANK() OVER(ORDER BY salary DESC) AS rank_no, DENSE_RANK() OVER(ORDER BY salary DESC) AS dense_no FROM employees ORDER BY row_no;

-- Expected Output:
-- employee_name | salary    | row_no | rank_no | dense_no
-- --------------+-----------+--------+---------+---------
-- Anita Rao     | 120000.00 | 1      | 1       | 1
-- Vikram Singh  | 90000.00  | 2      | 2       | 2
-- Rahul Sharma  | 85000.00  | 3      | 3       | 3
-- Arjun Reddy   | 85000.00  | 4      | 3       | 3
-- Suresh Kumar  | 78000.00  | 5      | 5       | 4
-- Divya Menon   | 72000.00  | 6      | 6       | 5
-- Kamal Basha   | 70000.00  | 7      | 7       | 6
-- Priya Nair    | 65000.00  | 8      | 8       | 7
-- Meera Das     | 60000.00  | 9      | 9       | 8
-- Sneha Iyer    | 55000.00  | 10     | 10      | 9
-- Farhan Ali    | 55000.00  | 11     | 10      | 9
-- Neha Gupta    | 50000.00  | 12     | 12      | 10
--

-- Explanation:
-- Shows the difference on ties.

-- ==================================================
-- Program 12: Ranking within departments
-- Topic: DENSE_RANK()
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Nth highest distinct value.

-- Syntax:
-- DENSE_RANK() OVER (PARTITION BY g ORDER BY c DESC)

-- Query:
SELECT department_id, employee_name, salary, DENSE_RANK() OVER(PARTITION BY department_id ORDER BY salary DESC) AS rnk FROM employees ORDER BY department_id, rnk, employee_id;

-- Expected Output:
-- department_id | employee_name | salary    | rnk
-- --------------+---------------+-----------+----
-- NULL          | Neha Gupta    | 50000.00  | 1
-- 1             | Anita Rao     | 120000.00 | 1
-- 1             | Rahul Sharma  | 85000.00  | 2
-- 1             | Arjun Reddy   | 85000.00  | 2
-- 1             | Suresh Kumar  | 78000.00  | 3
-- 2             | Divya Menon   | 72000.00  | 1
-- 2             | Kamal Basha   | 70000.00  | 2
-- 2             | Priya Nair    | 65000.00  | 3
-- 3             | Vikram Singh  | 90000.00  | 1
-- 3             | Sneha Iyer    | 55000.00  | 2
-- 3             | Farhan Ali    | 55000.00  | 2
-- 4             | Meera Das     | 60000.00  | 1
--

-- Explanation:
-- Ranking restarts per department.
