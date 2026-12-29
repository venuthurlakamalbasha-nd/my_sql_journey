-- ==================================================
-- Project: Student Management Database
-- Creates database proj_student, tables, constraints and sample data
-- ==================================================
CREATE DATABASE IF NOT EXISTS proj_student;
USE proj_student;
DROP TABLE IF EXISTS marks, enrollments, courses, students, departments;
CREATE TABLE departments (department_id INT PRIMARY KEY, department_name VARCHAR(40) NOT NULL UNIQUE);
CREATE TABLE students (student_id INT AUTO_INCREMENT PRIMARY KEY, student_name VARCHAR(50) NOT NULL, email VARCHAR(60) NOT NULL UNIQUE, department_id INT NOT NULL, registered_on DATE NOT NULL,
  FOREIGN KEY (department_id) REFERENCES departments(department_id));
CREATE TABLE courses (course_id INT PRIMARY KEY, course_name VARCHAR(50) NOT NULL, department_id INT NOT NULL, FOREIGN KEY (department_id) REFERENCES departments(department_id));
CREATE TABLE enrollments (enrollment_id INT AUTO_INCREMENT PRIMARY KEY, student_id INT NOT NULL, course_id INT NOT NULL, UNIQUE (student_id, course_id),
  FOREIGN KEY (student_id) REFERENCES students(student_id), FOREIGN KEY (course_id) REFERENCES courses(course_id));
CREATE TABLE marks (enrollment_id INT, exam_type VARCHAR(10) CHECK (exam_type IN ('Internal','Final')), score INT NOT NULL CHECK (score BETWEEN 0 AND 100),
  PRIMARY KEY (enrollment_id, exam_type), FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id));
INSERT INTO departments VALUES (1,'CSE'),(2,'ECE'),(3,'MECH');
INSERT INTO students (student_name,email,department_id,registered_on) VALUES ('Harsha','harsha@example.com',1,'2023-08-01'),('Indu','indu@example.com',1,'2023-08-02'),('Jeevan','jeevan@example.com',1,'2023-08-02'),
('Keerthi','keerthi@example.com',2,'2023-08-03'),('Lokesh','lokesh@example.com',2,'2023-08-04'),('Manasa','manasa@example.com',3,'2023-08-05');
INSERT INTO courses VALUES (1,'Database Systems',1),(2,'Operating Systems',1),(3,'Digital Electronics',2),(4,'Thermodynamics',3);
INSERT INTO enrollments (student_id,course_id) VALUES (1,1),(1,2),(2,1),(2,2),(3,1),(4,3),(4,1),(5,3),(6,4);
INSERT INTO marks VALUES (1,'Internal',82),(1,'Final',88),(2,'Internal',75),(2,'Final',79),(3,'Internal',91),(3,'Final',94),(4,'Internal',85),(4,'Final',89),
(5,'Internal',58),(5,'Final',44),(6,'Internal',78),(6,'Final',83),(7,'Internal',69),(7,'Final',73),(8,'Internal',36),(8,'Final',41),(9,'Internal',88),(9,'Final',90);
