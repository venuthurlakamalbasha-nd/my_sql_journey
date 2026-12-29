-- SQL, Database, DBMS, RDBMS and MySQL  (01_SQL_Introduction)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 01: Check which database you are using
-- Topic: SQL, Database, DBMS, RDBMS and MySQL
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To store large amounts of data safely and get answers from it quickly.

-- Syntax:
-- SHOW DATABASES;
-- USE database_name;
-- SHOW TABLES;
-- SELECT column_list FROM table_name;

-- Query:
SELECT DATABASE() AS current_database;

-- Expected Output:
-- current_database
-- ----------------
-- sql_journey
--

-- Explanation:
-- `DATABASE()` is a MySQL function returning the selected database.

-- ==================================================
-- Program 02: List the tables
-- Topic: SQL, Database, DBMS, RDBMS and MySQL
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To store large amounts of data safely and get answers from it quickly.

-- Syntax:
-- SHOW DATABASES;
-- USE database_name;
-- SHOW TABLES;
-- SELECT column_list FROM table_name;

-- Query:
SHOW TABLES FROM sql_journey LIKE '%s';

-- Expected Output:
-- Tables_in_sql_journey (%s)
-- --------------------------
-- courses
-- customers
-- departments
-- employees
-- enrollments
-- order_items
-- orders
-- products
-- students
--

-- Explanation:
-- Lists tables whose name ends in `s`. MySQL-specific.

-- ==================================================
-- Program 03: Read a whole table
-- Topic: SQL, Database, DBMS, RDBMS and MySQL
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To store large amounts of data safely and get answers from it quickly.

-- Syntax:
-- SHOW DATABASES;
-- USE database_name;
-- SHOW TABLES;
-- SELECT column_list FROM table_name;

-- Query:
SELECT department_id, department_name, location FROM departments ORDER BY department_id;

-- Expected Output:
-- department_id | department_name | location
-- --------------+-----------------+----------
-- 1             | Engineering     | Bengaluru
-- 2             | Data Analytics  | Hyderabad
-- 3             | Sales           | Mumbai
-- 4             | Human Resources | Chennai
-- 5             | Legal           | Delhi
--

-- Explanation:
-- Returns every row of the chosen columns, ordered by the key.
