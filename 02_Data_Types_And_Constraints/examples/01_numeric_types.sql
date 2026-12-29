-- Numeric Types: INT, BIGINT, FLOAT, DOUBLE, DECIMAL, BOOLEAN  (02_Data_Types_And_Constraints)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
-- NOTE: some programs raise an error ON PURPOSE. In the mysql client use --force;
-- in Workbench, run those programs one at a time.

-- ==================================================
-- Program 01: Exact versus approximate
-- Topic: Numeric Types: INT, BIGINT, FLOAT, DOUBLE, DECIMAL, BOOLEAN
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- The type controls range, accuracy and storage. Money must be exact.

-- Syntax:
-- column_name INT
-- column_name DECIMAL(10,2)
-- column_name BOOLEAN

-- Query:
DROP TABLE IF EXISTS demo_num;
CREATE TABLE demo_num (d DOUBLE, x DECIMAL(10,2));
INSERT INTO demo_num VALUES (0.1,0.10),(0.2,0.20);
SELECT SUM(d) AS double_sum, SUM(x) AS decimal_sum, SUM(d)=0.3 AS double_equals_03, SUM(x)=0.3 AS decimal_equals_03 FROM demo_num;
DROP TABLE demo_num;

-- Expected Output:
-- double_sum          | decimal_sum | double_equals_03 | decimal_equals_03
-- --------------------+-------------+------------------+------------------
-- 0.30000000000000004 | 0.30        | 0                | 1
--

-- Explanation:
-- The floating-point sum is not exactly 0.3; the decimal sum is.

-- ==================================================
-- Program 02: BOOLEAN is a tiny integer
-- Topic: Numeric Types: INT, BIGINT, FLOAT, DOUBLE, DECIMAL, BOOLEAN
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- The type controls range, accuracy and storage. Money must be exact.

-- Syntax:
-- column_name INT
-- column_name DECIMAL(10,2)
-- column_name BOOLEAN

-- Query:
DROP TABLE IF EXISTS demo_flag;
CREATE TABLE demo_flag (id INT, is_active BOOLEAN);
INSERT INTO demo_flag VALUES (1,TRUE),(2,FALSE);
SELECT id, is_active FROM demo_flag ORDER BY id;
DROP TABLE demo_flag;

-- Expected Output:
-- id | is_active
-- ---+----------
-- 1  | 1
-- 2  | 0
--

-- Explanation:
-- `TRUE` is stored as 1 and `FALSE` as 0 (MySQL-specific; PostgreSQL has a real boolean type).

-- ==================================================
-- Program 03: INT overflow
-- Topic: Numeric Types: INT, BIGINT, FLOAT, DOUBLE, DECIMAL, BOOLEAN
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- The type controls range, accuracy and storage. Money must be exact.

-- Syntax:
-- column_name INT
-- column_name DECIMAL(10,2)
-- column_name BOOLEAN

-- Query:
DROP TABLE IF EXISTS demo_big;
CREATE TABLE demo_big (small_id INT, big_id BIGINT);
INSERT INTO demo_big VALUES (1, 3000000000);
INSERT INTO demo_big VALUES (3000000000, 1);
SELECT * FROM demo_big;
DROP TABLE demo_big;

-- Expected Error (on purpose):
-- ERROR 1264: Out of range value for column 'small_id' at row 1
--
-- small_id | big_id
-- ---------+-----------
-- 1        | 3000000000
--

-- Explanation:
-- 3 billion fits `BIGINT` but not `INT`; strict mode rejects it.
