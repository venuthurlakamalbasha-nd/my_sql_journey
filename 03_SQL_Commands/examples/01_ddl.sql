-- DDL: CREATE, ALTER, RENAME, TRUNCATE, DROP  (03_SQL_Commands)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
SET SQL_SAFE_UPDATES = 0;  -- MySQL Workbench blocks some demo UPDATE/DELETE statements otherwise
-- NOTE: some programs raise an error ON PURPOSE. In the mysql client use --force;
-- in Workbench, run those programs one at a time.

-- ==================================================
-- Program 01: CREATE and ALTER
-- Topic: DDL: CREATE, ALTER, RENAME, TRUNCATE, DROP
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Tables must exist and evolve as requirements change.

-- Syntax:
-- CREATE TABLE t (col type);
-- ALTER TABLE t ADD col type | MODIFY col type | RENAME COLUMN a TO b | DROP COLUMN col;
-- RENAME TABLE old TO new;
-- TRUNCATE TABLE t;
-- DROP TABLE IF EXISTS t;

-- Query:
DROP TABLE IF EXISTS demo_item, demo_product;
CREATE TABLE demo_item (id INT PRIMARY KEY, title VARCHAR(30));
ALTER TABLE demo_item ADD price DECIMAL(8,2) DEFAULT 0;
ALTER TABLE demo_item MODIFY title VARCHAR(60) NOT NULL;
ALTER TABLE demo_item RENAME COLUMN title TO item_name;
SHOW COLUMNS FROM demo_item;

-- Expected Output:
-- Field     | Type         | Null | Key | Default | Extra
-- ----------+--------------+------+-----+---------+------
-- id        | int          | NO   | PRI | NULL    |
-- item_name | varchar(60)  | NO   |     | NULL    |
-- price     | decimal(8,2) | YES  |     | 0.00    |
--

-- Explanation:
-- A column is added, widened and renamed.

-- ==================================================
-- Program 02: RENAME a table
-- Topic: DDL: CREATE, ALTER, RENAME, TRUNCATE, DROP
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Tables must exist and evolve as requirements change.

-- Syntax:
-- CREATE TABLE t (col type);
-- ALTER TABLE t ADD col type | MODIFY col type | RENAME COLUMN a TO b | DROP COLUMN col;
-- RENAME TABLE old TO new;
-- TRUNCATE TABLE t;
-- DROP TABLE IF EXISTS t;

-- Query:
DROP TABLE IF EXISTS demo_item, demo_product;
CREATE TABLE demo_item (id INT PRIMARY KEY);
RENAME TABLE demo_item TO demo_product;
SHOW TABLES LIKE 'demo_product';

-- Expected Output:
-- Tables_in_sql_journey (demo_product)
-- ------------------------------------
-- demo_product
--

-- Explanation:
-- Only the name changes; data stays.

-- ==================================================
-- Program 03: TRUNCATE resets the counter, DELETE does not
-- Topic: DDL: CREATE, ALTER, RENAME, TRUNCATE, DROP
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Tables must exist and evolve as requirements change.

-- Syntax:
-- CREATE TABLE t (col type);
-- ALTER TABLE t ADD col type | MODIFY col type | RENAME COLUMN a TO b | DROP COLUMN col;
-- RENAME TABLE old TO new;
-- TRUNCATE TABLE t;
-- DROP TABLE IF EXISTS t;

-- Query:
DROP TABLE IF EXISTS demo_log;
CREATE TABLE demo_log (id INT AUTO_INCREMENT PRIMARY KEY, msg VARCHAR(20));
INSERT INTO demo_log (msg) VALUES ('a'),('b');
DELETE FROM demo_log;
INSERT INTO demo_log (msg) VALUES ('after delete');
SELECT * FROM demo_log;
TRUNCATE TABLE demo_log;
INSERT INTO demo_log (msg) VALUES ('after truncate');
SELECT * FROM demo_log;

-- Expected Output:
-- id | msg
-- ---+-------------
-- 3  | after delete
--
-- id | msg
-- ---+---------------
-- 1  | after truncate
--

-- Explanation:
-- After `DELETE` the next id is 3; after `TRUNCATE` it restarts at 1.

-- ==================================================
-- Program 04: DROP removes the table itself
-- Topic: DDL: CREATE, ALTER, RENAME, TRUNCATE, DROP
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Tables must exist and evolve as requirements change.

-- Syntax:
-- CREATE TABLE t (col type);
-- ALTER TABLE t ADD col type | MODIFY col type | RENAME COLUMN a TO b | DROP COLUMN col;
-- RENAME TABLE old TO new;
-- TRUNCATE TABLE t;
-- DROP TABLE IF EXISTS t;

-- Query:
DROP TABLE IF EXISTS demo_log;
SELECT * FROM demo_log;

-- Expected Error (on purpose):
-- ERROR 1146: Table 'sql_journey.demo_log' doesn't exist
--

-- Explanation:
-- The structure is gone, so selecting from it fails.
