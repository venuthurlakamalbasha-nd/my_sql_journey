-- SELF JOIN  (08_SQL_Joins)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 13: Employee and manager
-- Topic: SELF JOIN
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- For relationships inside one table.

-- Syntax:
-- SELECT a.col, b.col FROM t a JOIN t b ON a.parent_id = b.id;

-- Query:
SELECT e.employee_name, m.employee_name AS manager FROM employees e LEFT JOIN employees m ON m.employee_id=e.manager_id ORDER BY e.employee_id;

-- Expected Output:
-- employee_name | manager
-- --------------+-------------
-- Anita Rao     | NULL
-- Rahul Sharma  | Anita Rao
-- Kamal Basha   | Anita Rao
-- Priya Nair    | Kamal Basha
-- Vikram Singh  | Anita Rao
-- Sneha Iyer    | Vikram Singh
-- Arjun Reddy   | Rahul Sharma
-- Meera Das     | Anita Rao
-- Farhan Ali    | Vikram Singh
-- Divya Menon   | Kamal Basha
-- Suresh Kumar  | Rahul Sharma
-- Neha Gupta    | Anita Rao
--

-- Explanation:
-- The top manager has NULL.

-- ==================================================
-- Program 14: Earning more than the manager
-- Topic: SELF JOIN
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- For relationships inside one table.

-- Syntax:
-- SELECT a.col, b.col FROM t a JOIN t b ON a.parent_id = b.id;

-- Query:
SELECT e.employee_name, e.salary, m.employee_name AS manager, m.salary AS manager_salary FROM employees e JOIN employees m ON m.employee_id=e.manager_id WHERE e.salary>m.salary ORDER BY e.employee_id;

-- Expected Output:
-- employee_name | salary   | manager     | manager_salary
-- --------------+----------+-------------+---------------
-- Divya Menon   | 72000.00 | Kamal Basha | 70000.00
--

-- Explanation:
-- A classic interview question.

-- ==================================================
-- Program 15: Pairs in the same city
-- Topic: SELF JOIN
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- For relationships inside one table.

-- Syntax:
-- SELECT a.col, b.col FROM t a JOIN t b ON a.parent_id = b.id;

-- Query:
SELECT a.employee_name AS first_person, b.employee_name AS second_person, a.city FROM employees a JOIN employees b ON a.city=b.city AND a.employee_id<b.employee_id ORDER BY a.city, a.employee_id, b.employee_id;

-- Expected Output:
-- first_person | second_person | city
-- -------------+---------------+----------
-- Anita Rao    | Rahul Sharma  | Bengaluru
-- Anita Rao    | Divya Menon   | Bengaluru
-- Rahul Sharma | Divya Menon   | Bengaluru
-- Sneha Iyer   | Suresh Kumar  | Chennai
-- Priya Nair   | Arjun Reddy   | Hyderabad
-- Vikram Singh | Farhan Ali    | Mumbai
--

-- Explanation:
-- `<` avoids self-pairs and mirrored duplicates.
