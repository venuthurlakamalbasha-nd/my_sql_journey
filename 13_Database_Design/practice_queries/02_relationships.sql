-- Practice: One-to-One, One-to-Many, Many-to-Many, Keys and Integrity  (13_Database_Design)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Students per course.
-- Solution:
SELECT c.course_name, COUNT(e.student_id) AS students FROM courses c LEFT JOIN enrollments e USING(course_id) GROUP BY c.course_id, c.course_name ORDER BY c.course_id;
-- Result:
-- course_name        | students
-- -------------------+---------
-- SQL Fundamentals   | 5
-- Python Programming | 4
-- Statistics         | 3
-- Machine Learning   | 0
