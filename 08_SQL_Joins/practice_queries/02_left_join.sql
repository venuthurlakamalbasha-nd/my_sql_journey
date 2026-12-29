-- Practice: LEFT JOIN  (08_SQL_Joins)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Products never ordered.
-- Solution:
SELECT p.product_name FROM products p LEFT JOIN order_items i USING(product_id) WHERE i.order_item_id IS NULL;
-- Result:
-- product_name
-- ------------
-- Monitor

-- Problem 2: All students with their number of courses.
-- Solution:
SELECT s.student_name, COUNT(e.course_id) AS courses FROM students s LEFT JOIN enrollments e USING(student_id) GROUP BY s.student_id, s.student_name ORDER BY s.student_id;
-- Result:
-- student_name | courses
-- -------------+--------
-- Aarav        | 2
-- Bhavya       | 2
-- Charan       | 3
-- Deepika      | 2
-- Eshan        | 2
-- Fathima      | 1
-- Gokul        | 0

-- Problem 3: Departments with no employees.
-- Solution:
SELECT d.department_name FROM departments d LEFT JOIN employees e USING(department_id) WHERE e.employee_id IS NULL;
-- Result:
-- department_name
-- ---------------
-- Legal
