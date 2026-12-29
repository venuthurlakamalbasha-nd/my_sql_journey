-- DML: INSERT, UPDATE, DELETE  (03_SQL_Commands)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
SET SQL_SAFE_UPDATES = 0;  -- MySQL Workbench blocks some demo UPDATE/DELETE statements otherwise

-- ==================================================
-- Program 05: INSERT several rows and copy rows
-- Topic: DML: INSERT, UPDATE, DELETE
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Applications constantly record and correct data.

-- Syntax:
-- INSERT INTO t (cols) VALUES (...), (...);
-- UPDATE t SET col = value WHERE condition;
-- DELETE FROM t WHERE condition;

-- Query:
DROP TABLE IF EXISTS demo_staff;
CREATE TABLE demo_staff (employee_id INT PRIMARY KEY, employee_name VARCHAR(50), salary DECIMAL(10,2));
INSERT INTO demo_staff (employee_id, employee_name, salary) SELECT employee_id, employee_name, salary FROM employees WHERE department_id = 1;
INSERT INTO demo_staff VALUES (50,'New Joiner',40000);
SELECT * FROM demo_staff ORDER BY employee_id;

-- Expected Output:
-- employee_id | employee_name | salary
-- ------------+---------------+----------
-- 1           | Anita Rao     | 120000.00
-- 2           | Rahul Sharma  | 85000.00
-- 7           | Arjun Reddy   | 85000.00
-- 11          | Suresh Kumar  | 78000.00
-- 50          | New Joiner    | 40000.00
--

-- Explanation:
-- `INSERT ... SELECT` copies rows; `VALUES` adds typed rows.

-- ==================================================
-- Program 06: UPDATE with a condition
-- Topic: DML: INSERT, UPDATE, DELETE
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Applications constantly record and correct data.

-- Syntax:
-- INSERT INTO t (cols) VALUES (...), (...);
-- UPDATE t SET col = value WHERE condition;
-- DELETE FROM t WHERE condition;

-- Query:
UPDATE demo_staff SET salary = salary * 1.10 WHERE salary < 80000;
SELECT * FROM demo_staff ORDER BY employee_id;

-- Expected Output:
-- employee_id | employee_name | salary
-- ------------+---------------+----------
-- 1           | Anita Rao     | 120000.00
-- 2           | Rahul Sharma  | 85000.00
-- 7           | Arjun Reddy   | 85000.00
-- 11          | Suresh Kumar  | 85800.00
-- 50          | New Joiner    | 44000.00
--

-- Explanation:
-- Only rows under 80000 get a 10% raise. (Run the previous program first.)

-- ==================================================
-- Program 07: DELETE with a condition
-- Topic: DML: INSERT, UPDATE, DELETE
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Applications constantly record and correct data.

-- Syntax:
-- INSERT INTO t (cols) VALUES (...), (...);
-- UPDATE t SET col = value WHERE condition;
-- DELETE FROM t WHERE condition;

-- Query:
DELETE FROM demo_staff WHERE employee_id = 50;
SELECT COUNT(*) AS remaining FROM demo_staff;

-- Expected Output:
-- remaining
-- ---------
-- 4
--

-- Explanation:
-- One row is removed.

-- ==================================================
-- Program 08: Upsert (MySQL)
-- Topic: DML: INSERT, UPDATE, DELETE
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Applications constantly record and correct data.

-- Syntax:
-- INSERT INTO t (cols) VALUES (...), (...);
-- UPDATE t SET col = value WHERE condition;
-- DELETE FROM t WHERE condition;

-- Query:
INSERT INTO demo_staff VALUES (1,'Anita Rao',130000) AS new
ON DUPLICATE KEY UPDATE salary = new.salary;
SELECT * FROM demo_staff WHERE employee_id = 1;
DROP TABLE demo_staff;

-- Expected Output:
-- employee_id | employee_name | salary
-- ------------+---------------+----------
-- 1           | Anita Rao     | 130000.00
--

-- Explanation:
-- The key exists, so the row is updated instead of inserted (MySQL 8.0.19+ alias syntax).
