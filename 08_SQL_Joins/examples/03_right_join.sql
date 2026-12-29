-- RIGHT JOIN  (08_SQL_Joins)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 07: All departments via RIGHT JOIN
-- Topic: RIGHT JOIN
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- It is the mirror of LEFT JOIN.

-- Syntax:
-- SELECT cols FROM a RIGHT JOIN b ON a.key = b.key;

-- Query:
SELECT e.employee_name, d.department_name FROM employees e RIGHT JOIN departments d ON d.department_id=e.department_id WHERE d.department_id>=3 ORDER BY d.department_id, e.employee_id;

-- Expected Output:
-- employee_name | department_name
-- --------------+----------------
-- Vikram Singh  | Sales
-- Sneha Iyer    | Sales
-- Farhan Ali    | Sales
-- Meera Das     | Human Resources
-- NULL          | Legal
--

-- Explanation:
-- Legal is kept.

-- ==================================================
-- Program 08: The same as a LEFT JOIN
-- Topic: RIGHT JOIN
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- It is the mirror of LEFT JOIN.

-- Syntax:
-- SELECT cols FROM a RIGHT JOIN b ON a.key = b.key;

-- Query:
SELECT e.employee_name, d.department_name FROM departments d LEFT JOIN employees e ON d.department_id=e.department_id WHERE d.department_id>=3 ORDER BY d.department_id, e.employee_id;

-- Expected Output:
-- employee_name | department_name
-- --------------+----------------
-- Vikram Singh  | Sales
-- Sneha Iyer    | Sales
-- Farhan Ali    | Sales
-- Meera Das     | Human Resources
-- NULL          | Legal
--

-- Explanation:
-- Identical output with table order swapped.

-- ==================================================
-- Program 09: Courses and enrollments
-- Topic: RIGHT JOIN
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- It is the mirror of LEFT JOIN.

-- Syntax:
-- SELECT cols FROM a RIGHT JOIN b ON a.key = b.key;

-- Query:
SELECT s.student_name, c.course_name FROM enrollments en JOIN students s USING(student_id) RIGHT JOIN courses c ON c.course_id=en.course_id WHERE c.course_id=4 ORDER BY c.course_id, s.student_name;

-- Expected Output:
-- student_name | course_name
-- -------------+-----------------
-- NULL         | Machine Learning
--

-- Explanation:
-- A course nobody takes still appears.
