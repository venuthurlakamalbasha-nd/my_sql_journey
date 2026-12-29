-- EXISTS, NOT EXISTS, ANY, ALL  (04_SQL_Operators)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 19: EXISTS
-- Topic: EXISTS, NOT EXISTS, ANY, ALL
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To test related data without listing it.

-- Syntax:
-- WHERE [NOT] EXISTS (SELECT 1 FROM t WHERE correlation)
-- WHERE col > ANY (SELECT ...)
-- WHERE col > ALL (SELECT ...)

-- Query:
SELECT d.department_name FROM departments d WHERE EXISTS (SELECT 1 FROM employees e WHERE e.department_id = d.department_id) ORDER BY d.department_id;

-- Expected Output:
-- department_name
-- ---------------
-- Engineering
-- Data Analytics
-- Sales
-- Human Resources
--

-- Explanation:
-- Departments with at least one employee.

-- ==================================================
-- Program 20: NOT EXISTS
-- Topic: EXISTS, NOT EXISTS, ANY, ALL
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To test related data without listing it.

-- Syntax:
-- WHERE [NOT] EXISTS (SELECT 1 FROM t WHERE correlation)
-- WHERE col > ANY (SELECT ...)
-- WHERE col > ALL (SELECT ...)

-- Query:
SELECT d.department_name FROM departments d WHERE NOT EXISTS (SELECT 1 FROM employees e WHERE e.department_id = d.department_id) ORDER BY d.department_id;

-- Expected Output:
-- department_name
-- ---------------
-- Legal
--

-- Explanation:
-- Departments with nobody.

-- ==================================================
-- Program 21: ANY
-- Topic: EXISTS, NOT EXISTS, ANY, ALL
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To test related data without listing it.

-- Syntax:
-- WHERE [NOT] EXISTS (SELECT 1 FROM t WHERE correlation)
-- WHERE col > ANY (SELECT ...)
-- WHERE col > ALL (SELECT ...)

-- Query:
SELECT employee_name, salary FROM employees WHERE salary > ANY (SELECT salary FROM employees WHERE department_id = 1) ORDER BY salary, employee_id;

-- Expected Output:
-- employee_name | salary
-- --------------+----------
-- Rahul Sharma  | 85000.00
-- Arjun Reddy   | 85000.00
-- Vikram Singh  | 90000.00
-- Anita Rao     | 120000.00
--

-- Explanation:
-- Above the lowest department 1 salary.

-- ==================================================
-- Program 22: ALL
-- Topic: EXISTS, NOT EXISTS, ANY, ALL
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To test related data without listing it.

-- Syntax:
-- WHERE [NOT] EXISTS (SELECT 1 FROM t WHERE correlation)
-- WHERE col > ANY (SELECT ...)
-- WHERE col > ALL (SELECT ...)

-- Query:
SELECT employee_name, salary FROM employees WHERE salary > ALL (SELECT salary FROM employees WHERE department_id = 3) ORDER BY salary;

-- Expected Output:
-- employee_name | salary
-- --------------+----------
-- Anita Rao     | 120000.00
--

-- Explanation:
-- Above the highest department 3 salary.

-- ==================================================
-- Program 23: = ANY is IN
-- Topic: EXISTS, NOT EXISTS, ANY, ALL
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To test related data without listing it.

-- Syntax:
-- WHERE [NOT] EXISTS (SELECT 1 FROM t WHERE correlation)
-- WHERE col > ANY (SELECT ...)
-- WHERE col > ALL (SELECT ...)

-- Query:
SELECT employee_name FROM employees WHERE department_id = ANY (SELECT department_id FROM departments WHERE location='Mumbai') ORDER BY employee_id;

-- Expected Output:
-- employee_name
-- -------------
-- Vikram Singh
-- Sneha Iyer
-- Farhan Ali
--

-- Explanation:
-- Employees of departments located in Mumbai.
