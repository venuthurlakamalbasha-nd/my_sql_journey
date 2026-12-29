-- Practice: FULL OUTER JOIN and the MySQL Alternative  (08_SQL_Joins)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Full match of students and enrollments for student 7.
-- Solution:
SELECT s.student_name, e.course_id FROM students s LEFT JOIN enrollments e USING(student_id) WHERE s.student_id=7;
-- Result:
-- student_name | course_id
-- -------------+----------
-- Gokul        | NULL
