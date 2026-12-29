-- CROSS JOIN  (08_SQL_Joins)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 10: Small grid
-- Topic: CROSS JOIN
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To generate grids.

-- Syntax:
-- SELECT cols FROM a CROSS JOIN b;

-- Query:
SELECT s.size_name, c.colour FROM (SELECT 'S' AS size_name UNION ALL SELECT 'M') s CROSS JOIN (SELECT 'Red' AS colour UNION ALL SELECT 'Blue') c ORDER BY s.size_name, c.colour;

-- Expected Output:
-- size_name | colour
-- ----------+-------
-- M         | Blue
-- M         | Red
-- S         | Blue
-- S         | Red
--

-- Explanation:
-- 2 × 2 = 4 rows.

-- ==================================================
-- Program 11: Count combinations
-- Topic: CROSS JOIN
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To generate grids.

-- Syntax:
-- SELECT cols FROM a CROSS JOIN b;

-- Query:
SELECT COUNT(*) AS combinations FROM students CROSS JOIN courses;

-- Expected Output:
-- combinations
-- ------------
-- 28
--

-- Explanation:
-- 7 × 4.

-- ==================================================
-- Program 12: Missing enrollments
-- Topic: CROSS JOIN
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- To generate grids.

-- Syntax:
-- SELECT cols FROM a CROSS JOIN b;

-- Query:
SELECT s.student_name, c.course_name FROM students s CROSS JOIN courses c LEFT JOIN enrollments e ON e.student_id=s.student_id AND e.course_id=c.course_id WHERE e.enrollment_id IS NULL AND s.student_id<=3 ORDER BY s.student_id, c.course_id;

-- Expected Output:
-- student_name | course_name
-- -------------+-------------------
-- Aarav        | Statistics
-- Aarav        | Machine Learning
-- Bhavya       | Python Programming
-- Bhavya       | Machine Learning
-- Charan       | Machine Learning
--

-- Explanation:
-- Courses each student has not taken.
