-- SELECT, DISTINCT and Aliases  (05_Filtering_And_Sorting)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 01: Distinct cities
-- Topic: SELECT, DISTINCT and Aliases
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Cleaner output and shorter queries.

-- Syntax:
-- SELECT DISTINCT col1, col2 FROM table_name AS t;
-- SELECT col AS "Friendly Name" FROM table_name;

-- Query:
SELECT DISTINCT city FROM employees ORDER BY city;

-- Expected Output:
-- city
-- ---------
-- NULL
-- Anantapur
-- Bengaluru
-- Chennai
-- Delhi
-- Hyderabad
-- Mumbai
--

-- Explanation:
-- NULL appears once; MySQL sorts it first in ascending order.

-- ==================================================
-- Program 02: Distinct combinations
-- Topic: SELECT, DISTINCT and Aliases
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Cleaner output and shorter queries.

-- Syntax:
-- SELECT DISTINCT col1, col2 FROM table_name AS t;
-- SELECT col AS "Friendly Name" FROM table_name;

-- Query:
SELECT DISTINCT department_id, city FROM employees ORDER BY department_id, city;

-- Expected Output:
-- department_id | city
-- --------------+----------
-- NULL          | Delhi
-- 1             | Bengaluru
-- 1             | Chennai
-- 1             | Hyderabad
-- 2             | Anantapur
-- 2             | Bengaluru
-- 2             | Hyderabad
-- 3             | Chennai
-- 3             | Mumbai
-- 4             | NULL
--

-- Explanation:
-- Each unique pair once.

-- ==================================================
-- Program 03: Column alias
-- Topic: SELECT, DISTINCT and Aliases
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Cleaner output and shorter queries.

-- Syntax:
-- SELECT DISTINCT col1, col2 FROM table_name AS t;
-- SELECT col AS "Friendly Name" FROM table_name;

-- Query:
SELECT student_name AS "Student Name", age AS "Age (years)" FROM students ORDER BY student_id;

-- Expected Output:
-- Student Name | Age (years)
-- -------------+------------
-- Aarav        | 21
-- Bhavya       | 20
-- Charan       | 22
-- Deepika      | 21
-- Eshan        | 23
-- Fathima      | 20
-- Gokul        | 19
--

-- Explanation:
-- Quote aliases that contain spaces.

-- ==================================================
-- Program 04: Table alias
-- Topic: SELECT, DISTINCT and Aliases
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Cleaner output and shorter queries.

-- Syntax:
-- SELECT DISTINCT col1, col2 FROM table_name AS t;
-- SELECT col AS "Friendly Name" FROM table_name;

-- Query:
SELECT s.student_name, s.city FROM students AS s WHERE s.age > 21 ORDER BY s.student_id;

-- Expected Output:
-- student_name | city
-- -------------+----------
-- Charan       | Hyderabad
-- Eshan        | NULL
--

-- Explanation:
-- `s` stands for `students` inside this query.
