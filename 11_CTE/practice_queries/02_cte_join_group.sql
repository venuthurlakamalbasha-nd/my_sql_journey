-- Practice: Multiple CTEs, CTE with JOIN, GROUP BY and Subqueries  (11_CTE)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Top spending city.
-- Solution:
WITH t AS (SELECT c.city, SUM(i.quantity*i.unit_price) AS spend FROM customers c JOIN orders o USING(customer_id) JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY c.city) SELECT * FROM t ORDER BY spend DESC LIMIT 1;
-- Result:
-- city      | spend
-- ----------+----------
-- Bengaluru | 234500.00

-- Problem 2: Courses with average marks above 75.
-- Solution:
WITH a AS (SELECT course_id, AVG(marks) AS m FROM enrollments GROUP BY course_id) SELECT c.course_name, ROUND(a.m,2) AS avg_marks FROM a JOIN courses c USING(course_id) WHERE a.m>75 ORDER BY c.course_id;
-- Result:
-- course_name        | avg_marks
-- -------------------+----------
-- SQL Fundamentals   | 82.00
-- Python Programming | 84.00

-- Problem 3: Departments paying above the average department payroll.
-- Solution:
WITH p AS (SELECT department_id, SUM(salary) AS total FROM employees WHERE department_id IS NOT NULL GROUP BY department_id) SELECT * FROM p WHERE total>(SELECT AVG(total) FROM p) ORDER BY department_id;
-- Result:
-- department_id | total
-- --------------+----------
-- 1             | 368000.00
