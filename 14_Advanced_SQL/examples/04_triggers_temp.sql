-- Triggers and Temporary Tables  (14_Advanced_SQL)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
SET SQL_SAFE_UPDATES = 0;  -- MySQL Workbench blocks some demo UPDATE/DELETE statements otherwise
-- NOTE: some programs raise an error ON PURPOSE. In the mysql client use --force;
-- in Workbench, run those programs one at a time.

-- ==================================================
-- Program 13: Audit trigger
-- Topic: Triggers and Temporary Tables
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Auditing and rules; holding intermediate results.

-- Syntax:
-- CREATE TRIGGER name AFTER UPDATE ON t FOR EACH ROW ...;
-- CREATE TEMPORARY TABLE tmp AS SELECT ...;

-- Query:
DROP TABLE IF EXISTS demo_salary, demo_audit;
CREATE TABLE demo_salary (id INT PRIMARY KEY, salary INT);
CREATE TABLE demo_audit (id INT, old_salary INT, new_salary INT);
CREATE TRIGGER trg_salary_audit AFTER UPDATE ON demo_salary FOR EACH ROW INSERT INTO demo_audit VALUES (OLD.id, OLD.salary, NEW.salary);
INSERT INTO demo_salary VALUES (1,100),(2,200);
UPDATE demo_salary SET salary = salary + 10;
SELECT * FROM demo_audit ORDER BY id;

-- Expected Output:
-- id | old_salary | new_salary
-- ---+------------+-----------
-- 1  | 100        | 110
-- 2  | 200        | 210
--

-- Explanation:
-- One audit row for each updated row.

-- ==================================================
-- Program 14: Validation trigger
-- Topic: Triggers and Temporary Tables
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Auditing and rules; holding intermediate results.

-- Syntax:
-- CREATE TRIGGER name AFTER UPDATE ON t FOR EACH ROW ...;
-- CREATE TEMPORARY TABLE tmp AS SELECT ...;

-- Query:
DROP TRIGGER IF EXISTS trg_no_cut;
DELIMITER $$
CREATE TRIGGER trg_no_cut BEFORE UPDATE ON demo_salary FOR EACH ROW
BEGIN
    IF NEW.salary < OLD.salary THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Salary cannot be reduced';
    END IF;
END $$
DELIMITER ;
SELECT trigger_name, action_timing, event_manipulation FROM information_schema.triggers WHERE event_object_table='demo_salary' ORDER BY trigger_name;

-- Expected Output:
-- TRIGGER_NAME     | ACTION_TIMING | EVENT_MANIPULATION
-- -----------------+---------------+-------------------
-- trg_no_cut       | BEFORE        | UPDATE
-- trg_salary_audit | AFTER         | UPDATE
--

-- Explanation:
-- Both triggers on the table are now listed. (Run the previous program first.)

-- ==================================================
-- Program 15: The rule in action
-- Topic: Triggers and Temporary Tables
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Auditing and rules; holding intermediate results.

-- Syntax:
-- CREATE TRIGGER name AFTER UPDATE ON t FOR EACH ROW ...;
-- CREATE TEMPORARY TABLE tmp AS SELECT ...;

-- Query:
UPDATE demo_salary SET salary = 1 WHERE id = 1;

-- Expected Error (on purpose):
-- ERROR 1644: Salary cannot be reduced
--

-- Explanation:
-- `SIGNAL` raises a custom error.

-- ==================================================
-- Program 16: Temporary table
-- Topic: Triggers and Temporary Tables
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Auditing and rules; holding intermediate results.

-- Syntax:
-- CREATE TRIGGER name AFTER UPDATE ON t FOR EACH ROW ...;
-- CREATE TEMPORARY TABLE tmp AS SELECT ...;

-- Query:
DROP TEMPORARY TABLE IF EXISTS tmp_high;
CREATE TEMPORARY TABLE tmp_high AS SELECT employee_name, salary FROM employees WHERE salary >= 85000;
SELECT * FROM tmp_high ORDER BY salary DESC, employee_name;
DROP TEMPORARY TABLE tmp_high;
DROP TABLE demo_salary, demo_audit;

-- Expected Output:
-- employee_name | salary
-- --------------+----------
-- Anita Rao     | 120000.00
-- Vikram Singh  | 90000.00
-- Arjun Reddy   | 85000.00
-- Rahul Sharma  | 85000.00
--

-- Explanation:
-- Gone when dropped or when the session ends; triggers go with their table.
