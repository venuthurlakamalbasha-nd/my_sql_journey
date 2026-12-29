-- Views: Create, Update and Drop  (14_Advanced_SQL)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
SET SQL_SAFE_UPDATES = 0;  -- MySQL Workbench blocks some demo UPDATE/DELETE statements otherwise
-- NOTE: some programs raise an error ON PURPOSE. In the mysql client use --force;
-- in Workbench, run those programs one at a time.

-- ==================================================
-- Program 01: Create and query
-- Topic: Views: Create, Update and Drop
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To simplify queries and hide columns.

-- Syntax:
-- CREATE [OR REPLACE] VIEW v AS SELECT ... [WITH CHECK OPTION];
-- DROP VIEW IF EXISTS v;

-- Query:
CREATE OR REPLACE VIEW v_directory AS SELECT employee_id, employee_name, city FROM employees;
SELECT * FROM v_directory WHERE city='Bengaluru' ORDER BY employee_id;

-- Expected Output:
-- employee_id | employee_name | city
-- ------------+---------------+----------
-- 1           | Anita Rao     | Bengaluru
-- 2           | Rahul Sharma  | Bengaluru
-- 10          | Divya Menon   | Bengaluru
--

-- Explanation:
-- The view stores the query, not the data.

-- ==================================================
-- Program 02: Update through a view
-- Topic: Views: Create, Update and Drop
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To simplify queries and hide columns.

-- Syntax:
-- CREATE [OR REPLACE] VIEW v AS SELECT ... [WITH CHECK OPTION];
-- DROP VIEW IF EXISTS v;

-- Query:
DROP TABLE IF EXISTS demo_base;
CREATE TABLE demo_base (id INT PRIMARY KEY, qty INT);
INSERT INTO demo_base VALUES (1,5),(2,20);
CREATE OR REPLACE VIEW v_low AS SELECT id, qty FROM demo_base WHERE qty < 10 WITH CHECK OPTION;
UPDATE v_low SET qty=8 WHERE id=1;
SELECT * FROM demo_base ORDER BY id;

-- Expected Output:
-- id | qty
-- ---+----
-- 1  | 8
-- 2  | 20
--

-- Explanation:
-- The base table changes.

-- ==================================================
-- Program 03: WITH CHECK OPTION
-- Topic: Views: Create, Update and Drop
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To simplify queries and hide columns.

-- Syntax:
-- CREATE [OR REPLACE] VIEW v AS SELECT ... [WITH CHECK OPTION];
-- DROP VIEW IF EXISTS v;

-- Query:
UPDATE v_low SET qty=50 WHERE id=1;

-- Expected Error (on purpose):
-- ERROR 1369: CHECK OPTION failed 'sql_journey.v_low'
--

-- Explanation:
-- The new row would leave the view, so it is rejected. (Run the previous program first.)

-- ==================================================
-- Program 04: Drop views
-- Topic: Views: Create, Update and Drop
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To simplify queries and hide columns.

-- Syntax:
-- CREATE [OR REPLACE] VIEW v AS SELECT ... [WITH CHECK OPTION];
-- DROP VIEW IF EXISTS v;

-- Query:
DROP VIEW IF EXISTS v_directory, v_low;
DROP TABLE IF EXISTS demo_base;
SHOW TABLES LIKE 'v\_%';

-- Expected Output:
-- (empty result set - 0 rows)
--

-- Explanation:
-- Data in base tables is not affected by dropping a view.
