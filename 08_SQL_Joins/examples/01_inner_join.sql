-- INNER JOIN  (08_SQL_Joins)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 01: Employees with department names
-- Topic: INNER JOIN
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To combine related facts.

-- Syntax:
-- SELECT cols FROM a INNER JOIN b ON a.key = b.key;

-- Query:
SELECT e.employee_name, d.department_name FROM employees e INNER JOIN departments d ON d.department_id=e.department_id ORDER BY e.employee_id;

-- Expected Output:
-- employee_name | department_name
-- --------------+----------------
-- Anita Rao     | Engineering
-- Rahul Sharma  | Engineering
-- Kamal Basha   | Data Analytics
-- Priya Nair    | Data Analytics
-- Vikram Singh  | Sales
-- Sneha Iyer    | Sales
-- Arjun Reddy   | Engineering
-- Meera Das     | Human Resources
-- Farhan Ali    | Sales
-- Divya Menon   | Data Analytics
-- Suresh Kumar  | Engineering
--

-- Explanation:
-- Neha (no department) and Legal (no employees) are both missing.

-- ==================================================
-- Program 02: Join with a filter
-- Topic: INNER JOIN
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To combine related facts.

-- Syntax:
-- SELECT cols FROM a INNER JOIN b ON a.key = b.key;

-- Query:
SELECT e.employee_name, d.location, e.salary FROM employees e JOIN departments d ON d.department_id=e.department_id WHERE d.location='Bengaluru' ORDER BY e.salary DESC, e.employee_id;

-- Expected Output:
-- employee_name | location  | salary
-- --------------+-----------+----------
-- Anita Rao     | Bengaluru | 120000.00
-- Rahul Sharma  | Bengaluru | 85000.00
-- Arjun Reddy   | Bengaluru | 85000.00
-- Suresh Kumar  | Bengaluru | 78000.00
--

-- Explanation:
-- Filter on a column from the joined table.

-- ==================================================
-- Program 03: USING shorthand
-- Topic: INNER JOIN
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To combine related facts.

-- Syntax:
-- SELECT cols FROM a INNER JOIN b ON a.key = b.key;

-- Query:
SELECT employee_name, department_name FROM employees JOIN departments USING (department_id) WHERE department_id=2 ORDER BY employee_name;

-- Expected Output:
-- employee_name | department_name
-- --------------+----------------
-- Divya Menon   | Data Analytics
-- Kamal Basha   | Data Analytics
-- Priya Nair    | Data Analytics
--

-- Explanation:
-- `USING` works when the column names are identical.
