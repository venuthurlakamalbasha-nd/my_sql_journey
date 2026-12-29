-- Student Management Database: analysis queries. Run 01_schema_and_data.sql first.
USE proj_student;

-- ==================================================
-- Task 01: Student registration
-- Topic: Student Management Database
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Registers a student and rolls back so the script can be re-run.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
START TRANSACTION;
INSERT INTO students (student_name,email,department_id,registered_on) VALUES ('Nandu','nandu@example.com',3,'2024-08-01');
SELECT student_name, department_id, registered_on FROM students WHERE email='nandu@example.com';
ROLLBACK;

-- Expected Output:
-- student_name | department_id | registered_on
-- -------------+---------------+--------------
-- Nandu        | 3             | 2024-08-01

-- Explanation:
-- Registers a student and rolls back so the script can be re-run.

-- ==================================================
-- Task 02: Course enrollment
-- Topic: Student Management Database
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: The unique key prevents enrolling twice.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
START TRANSACTION;
INSERT INTO enrollments (student_id,course_id) VALUES (6,1);
SELECT s.student_name, c.course_name FROM enrollments e JOIN students s USING(student_id) JOIN courses c USING(course_id) WHERE s.student_id=6 ORDER BY c.course_id;
ROLLBACK;

-- Expected Output:
-- student_name | course_name
-- -------------+-----------------
-- Manasa       | Database Systems
-- Manasa       | Thermodynamics

-- Explanation:
-- The unique key prevents enrolling twice.

-- ==================================================
-- Task 03: Student-wise marks
-- Topic: Student Management Database
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Pivots exam types into columns.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT s.student_name, c.course_name, SUM(CASE WHEN m.exam_type='Internal' THEN m.score END) AS internal_score, SUM(CASE WHEN m.exam_type='Final' THEN m.score END) AS final_score FROM students s JOIN enrollments e USING(student_id) JOIN courses c USING(course_id) JOIN marks m USING(enrollment_id) GROUP BY s.student_id, s.student_name, c.course_id, c.course_name ORDER BY s.student_id, c.course_id;

-- Expected Output:
-- student_name | course_name         | internal_score | final_score
-- -------------+---------------------+----------------+------------
-- Harsha       | Database Systems    | 82             | 88
-- Harsha       | Operating Systems   | 75             | 79
-- Indu         | Database Systems    | 91             | 94
-- Indu         | Operating Systems   | 85             | 89
-- Jeevan       | Database Systems    | 58             | 44
-- Keerthi      | Database Systems    | 69             | 73
-- Keerthi      | Digital Electronics | 78             | 83
-- Lokesh       | Digital Electronics | 36             | 41
-- Manasa       | Thermodynamics      | 88             | 90

-- Explanation:
-- Pivots exam types into columns.

-- ==================================================
-- Task 04: Department-wise student count
-- Topic: Student Management Database
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Counts students per department.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT d.department_name, COUNT(s.student_id) AS students_count FROM departments d LEFT JOIN students s USING(department_id) GROUP BY d.department_id, d.department_name ORDER BY students_count DESC, d.department_name;

-- Expected Output:
-- department_name | students_count
-- ----------------+---------------
-- CSE             | 3
-- ECE             | 2
-- MECH            | 1

-- Explanation:
-- Counts students per department.

-- ==================================================
-- Task 05: Highest-scoring student per course
-- Topic: Student Management Database
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Ranks within each course.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
WITH t AS (SELECT e.course_id, e.student_id, AVG(m.score) AS avg_score FROM enrollments e JOIN marks m USING(enrollment_id) GROUP BY e.course_id, e.student_id), r AS (SELECT t.*, RANK() OVER (PARTITION BY course_id ORDER BY avg_score DESC) AS k FROM t) SELECT c.course_name, s.student_name, ROUND(r.avg_score,2) AS avg_score FROM r JOIN courses c USING(course_id) JOIN students s USING(student_id) WHERE r.k=1 ORDER BY c.course_id;

-- Expected Output:
-- course_name         | student_name | avg_score
-- --------------------+--------------+----------
-- Database Systems    | Indu         | 92.50
-- Operating Systems   | Indu         | 87.00
-- Digital Electronics | Keerthi      | 80.50
-- Thermodynamics      | Manasa       | 89.00

-- Explanation:
-- Ranks within each course.

-- ==================================================
-- Task 06: Average marks per course
-- Topic: Student Management Database
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Average over internal and final scores.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT c.course_name, ROUND(AVG(m.score),2) AS average_score FROM courses c JOIN enrollments e USING(course_id) JOIN marks m USING(enrollment_id) GROUP BY c.course_id, c.course_name ORDER BY average_score DESC;

-- Expected Output:
-- course_name         | average_score
-- --------------------+--------------
-- Thermodynamics      | 89.00
-- Operating Systems   | 82.00
-- Database Systems    | 74.88
-- Digital Electronics | 59.50

-- Explanation:
-- Average over internal and final scores.

-- ==================================================
-- Task 07: Ranking students
-- Topic: Student Management Database
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Overall merit list.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT s.student_name, ROUND(AVG(m.score),2) AS average_score, DENSE_RANK() OVER (ORDER BY AVG(m.score) DESC) AS overall_rank FROM students s JOIN enrollments e USING(student_id) JOIN marks m USING(enrollment_id) GROUP BY s.student_id, s.student_name ORDER BY overall_rank, s.student_name;

-- Expected Output:
-- student_name | average_score | overall_rank
-- -------------+---------------+-------------
-- Indu         | 89.75         | 1
-- Manasa       | 89.00         | 2
-- Harsha       | 81.00         | 3
-- Keerthi      | 75.75         | 4
-- Jeevan       | 51.00         | 5
-- Lokesh       | 38.50         | 6

-- Explanation:
-- Overall merit list.

-- ==================================================
-- Task 08: Students needing support
-- Topic: Student Management Database
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Final score below 50.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT DISTINCT s.student_name, c.course_name, m.score FROM students s JOIN enrollments e USING(student_id) JOIN courses c USING(course_id) JOIN marks m USING(enrollment_id) WHERE m.exam_type='Final' AND m.score < 50 ORDER BY m.score;

-- Expected Output:
-- student_name | course_name         | score
-- -------------+---------------------+------
-- Lokesh       | Digital Electronics | 41
-- Jeevan       | Database Systems    | 44

-- Explanation:
-- Final score below 50.
