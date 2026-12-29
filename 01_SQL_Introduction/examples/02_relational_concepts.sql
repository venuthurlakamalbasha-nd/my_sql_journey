-- Tables, Rows, Columns, Keys and Relationships  (01_SQL_Introduction)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 04: See the structure of a table
-- Topic: Tables, Rows, Columns, Keys and Relationships
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Splitting data into related tables avoids repeating the same facts and keeps data consistent.

-- Syntax:
-- DESCRIBE table_name;
-- SHOW CREATE TABLE table_name;

-- Query:
DESCRIBE employees;

-- Expected Output:
-- Field         | Type          | Null | Key | Default | Extra
-- --------------+---------------+------+-----+---------+------
-- employee_id   | int           | NO   | PRI | NULL    |
-- employee_name | varchar(50)   | NO   |     | NULL    |
-- email         | varchar(80)   | NO   | UNI | NULL    |
-- department_id | int           | YES  | MUL | NULL    |
-- manager_id    | int           | YES  | MUL | NULL    |
-- salary        | decimal(10,2) | NO   |     | NULL    |
-- hire_date     | date          | NO   |     | NULL    |
-- city          | varchar(50)   | YES  |     | NULL    |
--

-- Explanation:
-- `Key` shows PRI (primary), UNI (unique) and MUL (indexed, may repeat).

-- ==================================================
-- Program 05: Follow a relationship
-- Topic: Tables, Rows, Columns, Keys and Relationships
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Splitting data into related tables avoids repeating the same facts and keeps data consistent.

-- Syntax:
-- DESCRIBE table_name;
-- SHOW CREATE TABLE table_name;

-- Query:
SELECT e.employee_name, d.department_name
FROM employees AS e
JOIN departments AS d ON d.department_id = e.department_id
WHERE e.employee_id <= 4
ORDER BY e.employee_id;

-- Expected Output:
-- employee_name | department_name
-- --------------+----------------
-- Anita Rao     | Engineering
-- Rahul Sharma  | Engineering
-- Kamal Basha   | Data Analytics
-- Priya Nair    | Data Analytics
--

-- Explanation:
-- The foreign key `department_id` is matched with the primary key of `departments`.

-- ==================================================
-- Program 06: Count rows per table
-- Topic: Tables, Rows, Columns, Keys and Relationships
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Splitting data into related tables avoids repeating the same facts and keeps data consistent.

-- Syntax:
-- DESCRIBE table_name;
-- SHOW CREATE TABLE table_name;

-- Query:
SELECT 'departments' AS table_name, COUNT(*) AS row_count FROM departments
UNION ALL
SELECT 'employees', COUNT(*) FROM employees
ORDER BY table_name;

-- Expected Output:
-- table_name  | row_count
-- ------------+----------
-- departments | 5
-- employees   | 12
--

-- Explanation:
-- Two counts stacked into one result with `UNION ALL`.
