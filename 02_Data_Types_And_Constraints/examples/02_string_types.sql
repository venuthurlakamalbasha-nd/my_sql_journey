-- Text Types: CHAR, VARCHAR, TEXT  (02_Data_Types_And_Constraints)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
-- NOTE: some programs raise an error ON PURPOSE. In the mysql client use --force;
-- in Workbench, run those programs one at a time.

-- ==================================================
-- Program 04: CHAR trims trailing spaces, VARCHAR keeps them
-- Topic: Text Types: CHAR, VARCHAR, TEXT
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Right-sized text columns save space and protect data quality.

-- Syntax:
-- column_name CHAR(2)
-- column_name VARCHAR(100)
-- column_name TEXT

-- Query:
DROP TABLE IF EXISTS demo_str;
CREATE TABLE demo_str (c CHAR(6), v VARCHAR(6));
INSERT INTO demo_str VALUES ('ab  ','ab  ');
SELECT CHAR_LENGTH(c) AS char_len, CHAR_LENGTH(v) AS varchar_len FROM demo_str;
DROP TABLE demo_str;

-- Expected Output:
-- char_len | varchar_len
-- ---------+------------
-- 2        | 4
--

-- Explanation:
-- With default settings MySQL removes trailing pad spaces when reading `CHAR`.

-- ==================================================
-- Program 05: Characters versus bytes
-- Topic: Text Types: CHAR, VARCHAR, TEXT
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Right-sized text columns save space and protect data quality.

-- Syntax:
-- column_name CHAR(2)
-- column_name VARCHAR(100)
-- column_name TEXT

-- Query:
SELECT CHAR_LENGTH('₹100') AS characters_count, LENGTH('₹100') AS bytes_count;

-- Expected Output:
-- characters_count | bytes_count
-- -----------------+------------
-- 4                | 6
--

-- Explanation:
-- The rupee sign takes 3 bytes in utf8mb4.

-- ==================================================
-- Program 06: Value too long
-- Topic: Text Types: CHAR, VARCHAR, TEXT
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Right-sized text columns save space and protect data quality.

-- Syntax:
-- column_name CHAR(2)
-- column_name VARCHAR(100)
-- column_name TEXT

-- Query:
DROP TABLE IF EXISTS demo_code;
CREATE TABLE demo_code (state_code CHAR(2));
INSERT INTO demo_code VALUES ('KAR');
DROP TABLE demo_code;

-- Expected Error (on purpose):
-- ERROR 1406: Data too long for column 'state_code' at row 1
--

-- Explanation:
-- Strict mode rejects data longer than the column.
