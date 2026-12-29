-- Practice: WHERE, Multiple Conditions, Pattern Matching and NULL Handling  (05_Filtering_And_Sorting)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Students admitted in 2023.
-- Solution:
SELECT student_name FROM students WHERE admission_date BETWEEN '2023-01-01' AND '2023-12-31' ORDER BY student_id;
-- Result:
-- student_name
-- ------------
-- Aarav
-- Bhavya
-- Deepika

-- Problem 2: Employees with salary above 70000 in Bengaluru or Hyderabad.
-- Solution:
SELECT employee_name FROM employees WHERE salary>70000 AND city IN ('Bengaluru','Hyderabad') ORDER BY employee_id;
-- Result:
-- employee_name
-- -------------
-- Anita Rao
-- Rahul Sharma
-- Arjun Reddy
-- Divya Menon

-- Problem 3: Students with a known city not equal to Bengaluru.
-- Solution:
SELECT student_name, city FROM students WHERE city IS NOT NULL AND city<>'Bengaluru' ORDER BY student_id;
-- Result:
-- student_name | city
-- -------------+----------
-- Bhavya       | Anantapur
-- Charan       | Hyderabad
-- Deepika      | Chennai
-- Gokul        | Anantapur
