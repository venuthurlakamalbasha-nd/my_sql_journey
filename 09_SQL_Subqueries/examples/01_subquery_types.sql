-- Single-row, Multiple-row, Single-column and Multiple-column Subqueries  (09_SQL_Subqueries)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
-- NOTE: some programs raise an error ON PURPOSE. In the mysql client use --force;
-- in Workbench, run those programs one at a time.

-- ==================================================
-- Program 01: Single-row
-- Topic: Single-row, Multiple-row, Single-column and Multiple-column Subqueries
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To use the result of one question inside another.

-- Syntax:
-- WHERE col = (SELECT single_value ...)
-- WHERE col IN (SELECT one_column ...)
-- WHERE (c1, c2) IN (SELECT c1, c2 ...)

-- Query:
SELECT employee_name, salary FROM employees WHERE salary = (SELECT MAX(salary) FROM employees);

-- Expected Output:
-- employee_name | salary
-- --------------+----------
-- Anita Rao     | 120000.00
--

-- Explanation:
-- The inner query returns one number.

-- ==================================================
-- Program 02: Multiple-row, single column with IN
-- Topic: Single-row, Multiple-row, Single-column and Multiple-column Subqueries
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To use the result of one question inside another.

-- Syntax:
-- WHERE col = (SELECT single_value ...)
-- WHERE col IN (SELECT one_column ...)
-- WHERE (c1, c2) IN (SELECT c1, c2 ...)

-- Query:
SELECT employee_name FROM employees WHERE department_id IN (SELECT department_id FROM departments WHERE location IN ('Mumbai','Chennai')) ORDER BY employee_id;

-- Expected Output:
-- employee_name
-- -------------
-- Vikram Singh
-- Sneha Iyer
-- Meera Das
-- Farhan Ali
--

-- Explanation:
-- The inner query returns a list.

-- ==================================================
-- Program 03: Multiple columns
-- Topic: Single-row, Multiple-row, Single-column and Multiple-column Subqueries
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To use the result of one question inside another.

-- Syntax:
-- WHERE col = (SELECT single_value ...)
-- WHERE col IN (SELECT one_column ...)
-- WHERE (c1, c2) IN (SELECT c1, c2 ...)

-- Query:
SELECT employee_name, department_id, salary FROM employees WHERE (department_id, salary) IN (SELECT department_id, MAX(salary) FROM employees GROUP BY department_id) ORDER BY department_id;

-- Expected Output:
-- employee_name | department_id | salary
-- --------------+---------------+----------
-- Anita Rao     | 1             | 120000.00
-- Divya Menon   | 2             | 72000.00
-- Vikram Singh  | 3             | 90000.00
-- Meera Das     | 4             | 60000.00
--

-- Explanation:
-- Top earner per department.

-- ==================================================
-- Program 04: ANY and ALL
-- Topic: Single-row, Multiple-row, Single-column and Multiple-column Subqueries
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To use the result of one question inside another.

-- Syntax:
-- WHERE col = (SELECT single_value ...)
-- WHERE col IN (SELECT one_column ...)
-- WHERE (c1, c2) IN (SELECT c1, c2 ...)

-- Query:
SELECT product_name, price FROM products WHERE price > ALL (SELECT price FROM products WHERE category='Furniture') ORDER BY price;
SELECT product_name, price FROM products WHERE category='Stationery' AND price < ANY (SELECT price FROM products WHERE category='Electronics') ORDER BY price;

-- Expected Output:
-- product_name | price
-- -------------+---------
-- Monitor      | 14000.00
-- Laptop       | 55000.00
--
-- product_name | price
-- -------------+-------
-- Notebook     | 80.00
-- Pen Pack     | 150.00
--

-- Explanation:
-- Above every furniture price; below some electronics price.

-- ==================================================
-- Program 05: Too many rows
-- Topic: Single-row, Multiple-row, Single-column and Multiple-column Subqueries
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To use the result of one question inside another.

-- Syntax:
-- WHERE col = (SELECT single_value ...)
-- WHERE col IN (SELECT one_column ...)
-- WHERE (c1, c2) IN (SELECT c1, c2 ...)

-- Query:
SELECT employee_name FROM employees WHERE salary = (SELECT salary FROM employees WHERE department_id=1);

-- Expected Error (on purpose):
-- ERROR 1242: Subquery returns more than 1 row
--

-- Explanation:
-- `=` needs exactly one row.
