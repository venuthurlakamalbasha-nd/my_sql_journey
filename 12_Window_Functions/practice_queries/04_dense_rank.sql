-- Practice: DENSE_RANK()  (12_Window_Functions)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Rank products by price with DENSE_RANK().
-- Solution:
SELECT product_name, price, DENSE_RANK() OVER(ORDER BY price DESC) AS rnk FROM products ORDER BY rnk, product_id;
-- Result:
-- product_name | price    | rnk
-- -------------+----------+----
-- Laptop       | 55000.00 | 1
-- Monitor      | 14000.00 | 2
-- Desk         | 12000.00 | 3
-- Office Chair | 7500.00  | 4
-- Keyboard     | 1200.00  | 5
-- Mouse        | 600.00   | 6
-- Pen Pack     | 150.00   | 7
-- Notebook     | 80.00    | 8

-- Problem 2: Rank enrollments by marks (graded only).
-- Solution:
SELECT enrollment_id, marks, DENSE_RANK() OVER(ORDER BY marks DESC) AS rnk FROM enrollments WHERE marks IS NOT NULL ORDER BY rnk, enrollment_id;
-- Result:
-- enrollment_id | marks | rnk
-- --------------+-------+----
-- 3             | 95    | 1
-- 6             | 91    | 2
-- 1             | 88    | 3
-- 9             | 88    | 3
-- 8             | 85    | 4
-- 4             | 82    | 5
-- 2             | 76    | 6
-- 7             | 74    | 7
-- 12            | 72    | 8
-- 5             | 67    | 9
-- 10            | 45    | 10

-- Problem 3: Rank students inside each course.
-- Solution:
SELECT course_id, student_id, DENSE_RANK() OVER(PARTITION BY course_id ORDER BY marks DESC) AS rnk FROM enrollments WHERE marks IS NOT NULL ORDER BY course_id, rnk, student_id;
-- Result:
-- course_id | student_id | rnk
-- ----------+------------+----
-- 1         | 2          | 1
-- 1         | 1          | 2
-- 1         | 4          | 2
-- 1         | 6          | 3
-- 1         | 3          | 4
-- 2         | 3          | 1
-- 2         | 4          | 2
-- 2         | 1          | 3
-- 3         | 2          | 1
-- 3         | 3          | 2
-- 3         | 5          | 3

-- Problem 4: Employees holding rank 2 in salary.
-- Solution:
WITH r AS (SELECT employee_name, salary, DENSE_RANK() OVER(ORDER BY salary DESC) AS rnk FROM employees) SELECT * FROM r WHERE rnk=2 ORDER BY employee_name;
-- Result:
-- employee_name | salary   | rnk
-- --------------+----------+----
-- Vikram Singh  | 90000.00 | 2

-- Problem 5: Rank departments by payroll.
-- Solution:
SELECT department_id, SUM(salary) AS total, DENSE_RANK() OVER(ORDER BY SUM(salary) DESC) AS rnk FROM employees WHERE department_id IS NOT NULL GROUP BY department_id ORDER BY rnk;
-- Result:
-- department_id | total     | rnk
-- --------------+-----------+----
-- 1             | 368000.00 | 1
-- 2             | 207000.00 | 2
-- 3             | 200000.00 | 3
-- 4             | 60000.00  | 4
