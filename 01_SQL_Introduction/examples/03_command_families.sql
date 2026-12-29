-- Introduction to SQL Command Categories  (01_SQL_Introduction)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 07: DDL, DML and DQL together
-- Topic: Introduction to SQL Command Categories
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Knowing the family tells you what a command affects and whether it can be rolled back.

-- Syntax:
-- CREATE TABLE ... ;          -- DDL
-- INSERT INTO ... ;           -- DML
-- SELECT ... ;                -- DQL
-- GRANT ... ;                 -- DCL
-- COMMIT;                     -- TCL

-- Query:
DROP TABLE IF EXISTS demo_notes;
CREATE TABLE demo_notes (note_id INT PRIMARY KEY, note VARCHAR(50));
INSERT INTO demo_notes VALUES (1, 'first note');
SELECT * FROM demo_notes;
DROP TABLE demo_notes;

-- Expected Output:
-- note_id | note
-- --------+-----------
-- 1       | first note
--

-- Explanation:
-- Create a structure, add a row, read it, remove the structure.

-- ==================================================
-- Program 08: TCL: undo a change
-- Topic: Introduction to SQL Command Categories
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Knowing the family tells you what a command affects and whether it can be rolled back.

-- Syntax:
-- CREATE TABLE ... ;          -- DDL
-- INSERT INTO ... ;           -- DML
-- SELECT ... ;                -- DQL
-- GRANT ... ;                 -- DCL
-- COMMIT;                     -- TCL

-- Query:
DROP TABLE IF EXISTS demo_notes;
CREATE TABLE demo_notes (note_id INT PRIMARY KEY);
START TRANSACTION;
INSERT INTO demo_notes VALUES (1);
ROLLBACK;
SELECT COUNT(*) AS rows_after_rollback FROM demo_notes;
DROP TABLE demo_notes;

-- Expected Output:
-- rows_after_rollback
-- -------------------
-- 0
--

-- Explanation:
-- The insert is cancelled by `ROLLBACK`.

-- ==================================================
-- Program 09: DCL: look at your own privileges
-- Topic: Introduction to SQL Command Categories
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Knowing the family tells you what a command affects and whether it can be rolled back.

-- Syntax:
-- CREATE TABLE ... ;          -- DDL
-- INSERT INTO ... ;           -- DML
-- SELECT ... ;                -- DQL
-- GRANT ... ;                 -- DCL
-- COMMIT;                     -- TCL

-- Query:
-- unordered
SELECT CURRENT_USER() AS logged_in_as;

-- Expected Output:
-- logged_in_as
-- -----------------
-- builder@localhost
--

-- Explanation:
-- `CURRENT_USER()` shows the account whose privileges apply. The result depends on your login.
