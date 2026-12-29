-- ==================================================
-- Sample database: students, courses, enrollments
-- Database: sql_journey   (MySQL 8.0)
-- Independent of the other files.
-- Safe to re-run: it drops and recreates only its own tables.
-- ==================================================
CREATE DATABASE IF NOT EXISTS sql_journey;
USE sql_journey;
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS courses;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE students (
    student_id     INT PRIMARY KEY,
    student_name   VARCHAR(50) NOT NULL,
    city           VARCHAR(50) NULL,
    age            INT NOT NULL CHECK (age BETWEEN 16 AND 60),
    admission_date DATE NOT NULL
);

CREATE TABLE courses (
    course_id   INT PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL UNIQUE,
    credits     INT NOT NULL
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id    INT NOT NULL,
    course_id     INT NOT NULL,
    marks         INT NULL CHECK (marks BETWEEN 0 AND 100),  -- NULL = not yet graded
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO students VALUES
(1,'Aarav','Bengaluru',21,'2023-08-01'),(2,'Bhavya','Anantapur',20,'2023-08-01'),
(3,'Charan','Hyderabad',22,'2022-08-01'),(4,'Deepika','Chennai',21,'2023-08-01'),
(5,'Eshan',NULL,23,'2022-08-01'),(6,'Fathima','Bengaluru',20,'2024-08-01'),
(7,'Gokul','Anantapur',19,'2024-08-01');   -- not enrolled in any course

INSERT INTO courses VALUES
(1,'SQL Fundamentals',3),(2,'Python Programming',4),(3,'Statistics',3),(4,'Machine Learning',4);

INSERT INTO enrollments (student_id, course_id, marks) VALUES
(1,1,88),(1,2,76),(2,1,95),(2,3,82),(3,1,67),(3,2,91),
(3,3,74),(4,2,85),(4,1,88),(5,3,45),(5,2,NULL),(6,1,72);
