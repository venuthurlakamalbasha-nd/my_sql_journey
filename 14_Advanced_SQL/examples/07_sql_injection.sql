-- SQL Injection Prevention and Parameterized Queries  (14_Advanced_SQL)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 23: How concatenation goes wrong (on your own sample data)
-- Topic: SQL Injection Prevention and Parameterized Queries
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- It is one of the most serious web security risks.

-- Syntax:
-- PREPARE stmt FROM 'SELECT ... WHERE col = ?';
-- EXECUTE stmt USING @value;
-- DEALLOCATE PREPARE stmt;

-- Query:
SET @typed = 'x'' OR ''1''=''1';
SET @unsafe = CONCAT('SELECT COUNT(*) AS rows_returned FROM employees WHERE employee_name = ''', @typed, '''');
PREPARE s FROM @unsafe;
EXECUTE s;
DEALLOCATE PREPARE s;

-- Expected Output:
-- rows_returned
-- -------------
-- 12
--

-- Explanation:
-- The input became part of the SQL, so every row matches.

-- ==================================================
-- Program 24: The safe version
-- Topic: SQL Injection Prevention and Parameterized Queries
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- It is one of the most serious web security risks.

-- Syntax:
-- PREPARE stmt FROM 'SELECT ... WHERE col = ?';
-- EXECUTE stmt USING @value;
-- DEALLOCATE PREPARE stmt;

-- Query:
PREPARE s FROM 'SELECT COUNT(*) AS rows_returned FROM employees WHERE employee_name = ?';
SET @typed = 'x'' OR ''1''=''1';
EXECUTE s USING @typed;
DEALLOCATE PREPARE s;

-- Expected Output:
-- rows_returned
-- -------------
-- 0
--

-- Explanation:
-- The same input is treated only as a value and matches nothing.

-- ==================================================
-- Program 25: Reusing a prepared statement
-- Topic: SQL Injection Prevention and Parameterized Queries
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- It is one of the most serious web security risks.

-- Syntax:
-- PREPARE stmt FROM 'SELECT ... WHERE col = ?';
-- EXECUTE stmt USING @value;
-- DEALLOCATE PREPARE stmt;

-- Query:
PREPARE s FROM 'SELECT employee_name FROM employees WHERE department_id = ? ORDER BY employee_id';
SET @d = 2;
EXECUTE s USING @d;
SET @d = 4;
EXECUTE s USING @d;
DEALLOCATE PREPARE s;

-- Expected Output:
-- employee_name
-- -------------
-- Kamal Basha
-- Priya Nair
-- Divya Menon
--
-- employee_name
-- -------------
-- Meera Das
--

-- Explanation:
-- Prepare once, execute with different values.
