-- Practice: String Functions  (06_SQL_Functions)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Initial letter of each student.
-- Solution:
SELECT student_name, LEFT(student_name,1) AS initial FROM students ORDER BY student_id;
-- Result:
-- student_name | initial
-- -------------+--------
-- Aarav        | A
-- Bhavya       | B
-- Charan       | C
-- Deepika      | D
-- Eshan        | E
-- Fathima      | F
-- Gokul        | G

-- Problem 2: Names longer than 11 characters.
-- Solution:
SELECT employee_name FROM employees WHERE CHAR_LENGTH(employee_name)>11 ORDER BY employee_id;
-- Result:
-- employee_name
-- -------------
-- Rahul Sharma
-- Vikram Singh
-- Suresh Kumar

-- Problem 3: First names only.
-- Solution:
SELECT SUBSTRING_INDEX(employee_name,' ',1) AS first_name FROM employees ORDER BY employee_id;
-- Result:
-- first_name
-- ----------
-- Anita
-- Rahul
-- Kamal
-- Priya
-- Vikram
-- Sneha
-- Arjun
-- Meera
-- Farhan
-- Divya
-- Suresh
-- Neha
