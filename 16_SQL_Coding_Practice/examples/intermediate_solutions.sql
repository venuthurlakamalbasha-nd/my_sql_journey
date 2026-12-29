-- Intermediate solutions (MySQL 8.0)
USE sql_journey;

-- ==================================================
-- Problem 56: Show each employee with department name.
-- Topic: departments, employees
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT e.employee_name, d.department_name FROM employees e JOIN departments d ON d.department_id=e.department_id ORDER BY e.employee_id;

-- Expected Output:
-- employee_name | department_name
-- --------------+----------------
-- Anita Rao     | Engineering
-- Rahul Sharma  | Engineering
-- Kamal Basha   | Data Analytics
-- Priya Nair    | Data Analytics
-- Vikram Singh  | Sales
-- Sneha Iyer    | Sales
-- Arjun Reddy   | Engineering
-- Meera Das     | Human Resources
-- Farhan Ali    | Sales
-- Divya Menon   | Data Analytics
-- Suresh Kumar  | Engineering

-- Explanation:
-- Join on department id -> select names

-- ==================================================
-- Problem 57: Show every employee, including those without a department.
-- Topic: departments, employees
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT e.employee_name, COALESCE(d.department_name,'Unassigned') AS department FROM employees e LEFT JOIN departments d USING(department_id) ORDER BY e.employee_id;

-- Expected Output:
-- employee_name | department
-- --------------+----------------
-- Anita Rao     | Engineering
-- Rahul Sharma  | Engineering
-- Kamal Basha   | Data Analytics
-- Priya Nair    | Data Analytics
-- Vikram Singh  | Sales
-- Sneha Iyer    | Sales
-- Arjun Reddy   | Engineering
-- Meera Das     | Human Resources
-- Farhan Ali    | Sales
-- Divya Menon   | Data Analytics
-- Suresh Kumar  | Engineering
-- Neha Gupta    | Unassigned

-- Explanation:
-- Left join -> replace NULL

-- ==================================================
-- Problem 58: List each order with the customer name.
-- Topic: customers, orders
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT o.order_id, c.customer_name, o.status FROM orders o JOIN customers c USING(customer_id) ORDER BY o.order_id;

-- Expected Output:
-- order_id | customer_name | status
-- ---------+---------------+----------
-- 1001     | Asha Traders  | Delivered
-- 1002     | Bharat Stores | Delivered
-- 1003     | Chitra Mart   | Delivered
-- 1004     | Asha Traders  | Delivered
-- 1005     | Deepak Jain   | Cancelled
-- 1006     | Esha Retail   | Delivered
-- 1007     | Bharat Stores | Delivered
-- 1008     | Ganesh Rao    | Delivered
-- 1009     | Asha Traders  | Delivered
-- 1010     | Harini S      | Pending
-- 1011     | Esha Retail   | Delivered
-- 1012     | Chitra Mart   | Pending

-- Explanation:
-- Join orders to customers

-- ==================================================
-- Problem 59: List order lines with product names.
-- Topic: products, order_items
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT i.order_id, p.product_name, i.quantity FROM order_items i JOIN products p USING(product_id) ORDER BY i.order_id, p.product_name;

-- Expected Output:
-- order_id | product_name | quantity
-- ---------+--------------+---------
-- 1001     | Laptop       | 1
-- 1001     | Mouse        | 2
-- 1002     | Office Chair | 4
-- 1003     | Notebook     | 50
-- 1003     | Pen Pack     | 10
-- 1004     | Keyboard     | 5
-- 1005     | Desk         | 1
-- 1006     | Laptop       | 2
-- 1007     | Keyboard     | 4
-- 1007     | Mouse        | 10
-- 1008     | Desk         | 2
-- 1008     | Office Chair | 2
-- 1009     | Laptop       | 1
-- 1010     | Notebook     | 100
-- 1011     | Mouse        | 3
-- 1011     | Office Chair | 1
-- 1012     | Pen Pack     | 20

-- Explanation:
-- Join items to products

-- ==================================================
-- Problem 60: Show employees with their manager's name.
-- Topic: employees
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT e.employee_name, m.employee_name AS manager_name FROM employees e LEFT JOIN employees m ON m.employee_id=e.manager_id ORDER BY e.employee_id;

-- Expected Output:
-- employee_name | manager_name
-- --------------+-------------
-- Anita Rao     | NULL
-- Rahul Sharma  | Anita Rao
-- Kamal Basha   | Anita Rao
-- Priya Nair    | Kamal Basha
-- Vikram Singh  | Anita Rao
-- Sneha Iyer    | Vikram Singh
-- Arjun Reddy   | Rahul Sharma
-- Meera Das     | Anita Rao
-- Farhan Ali    | Vikram Singh
-- Divya Menon   | Kamal Basha
-- Suresh Kumar  | Rahul Sharma
-- Neha Gupta    | Anita Rao

-- Explanation:
-- Self join on manager id

-- ==================================================
-- Problem 61: Find departments with no employees.
-- Topic: departments, employees
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT d.department_name FROM departments d LEFT JOIN employees e USING(department_id) WHERE e.employee_id IS NULL;

-- Expected Output:
-- department_name
-- ---------------
-- Legal

-- Explanation:
-- Left join -> keep unmatched

-- Alternative:
-- SELECT department_name FROM departments d WHERE NOT EXISTS (SELECT 1 FROM employees e WHERE e.department_id=d.department_id);

-- ==================================================
-- Problem 62: Find customers who never ordered.
-- Topic: customers, orders
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT c.customer_name FROM customers c LEFT JOIN orders o USING(customer_id) WHERE o.order_id IS NULL;

-- Expected Output:
-- customer_name
-- -------------
-- Imran Khan

-- Explanation:
-- Anti-join

-- Alternative:
-- SELECT customer_name FROM customers c WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.customer_id=c.customer_id);

-- ==================================================
-- Problem 63: Find products never sold.
-- Topic: products, order_items
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT p.product_name FROM products p LEFT JOIN order_items i USING(product_id) WHERE i.order_item_id IS NULL;

-- Expected Output:
-- product_name
-- ------------
-- Monitor

-- Explanation:
-- Anti-join products to items

-- ==================================================
-- Problem 64: List students with course names and marks.
-- Topic: students, courses, enrollments
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT s.student_name, c.course_name, e.marks FROM enrollments e JOIN students s USING(student_id) JOIN courses c USING(course_id) ORDER BY s.student_id, c.course_id;

-- Expected Output:
-- student_name | course_name        | marks
-- -------------+--------------------+------
-- Aarav        | SQL Fundamentals   | 88
-- Aarav        | Python Programming | 76
-- Bhavya       | SQL Fundamentals   | 95
-- Bhavya       | Statistics         | 82
-- Charan       | SQL Fundamentals   | 67
-- Charan       | Python Programming | 91
-- Charan       | Statistics         | 74
-- Deepika      | SQL Fundamentals   | 88
-- Deepika      | Python Programming | 85
-- Eshan        | Python Programming | NULL
-- Eshan        | Statistics         | 45
-- Fathima      | SQL Fundamentals   | 72

-- Explanation:
-- Join three tables

-- ==================================================
-- Problem 65: Find students not enrolled anywhere.
-- Topic: students, enrollments
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT s.student_name FROM students s LEFT JOIN enrollments e USING(student_id) WHERE e.enrollment_id IS NULL;

-- Expected Output:
-- student_name
-- ------------
-- Gokul

-- Explanation:
-- Anti-join

-- ==================================================
-- Problem 66: Calculate the total of every order.
-- Topic: order_items
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT order_id, SUM(quantity*unit_price) AS order_total FROM order_items GROUP BY order_id ORDER BY order_id;

-- Expected Output:
-- order_id | order_total
-- ---------+------------
-- 1001     | 56200.00
-- 1002     | 30000.00
-- 1003     | 5500.00
-- 1004     | 6000.00
-- 1005     | 12000.00
-- 1006     | 108000.00
-- 1007     | 10100.00
-- 1008     | 39000.00
-- 1009     | 55000.00
-- 1010     | 7500.00
-- 1011     | 9300.00
-- 1012     | 2800.00

-- Explanation:
-- Multiply per line -> sum per order

-- ==================================================
-- Problem 67: Show payroll by department name.
-- Topic: departments, employees
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT d.department_name, SUM(e.salary) AS payroll FROM departments d JOIN employees e USING(department_id) GROUP BY d.department_id, d.department_name ORDER BY payroll DESC;

-- Expected Output:
-- department_name | payroll
-- ----------------+----------
-- Engineering     | 368000.00
-- Data Analytics  | 207000.00
-- Sales           | 200000.00
-- Human Resources | 60000.00

-- Explanation:
-- Join -> group -> sum

-- ==================================================
-- Problem 68: Show delivered revenue per customer.
-- Topic: customers, orders, order_items
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT c.customer_name, SUM(i.quantity*i.unit_price) AS revenue FROM customers c JOIN orders o USING(customer_id) JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY c.customer_id, c.customer_name ORDER BY revenue DESC, c.customer_name;

-- Expected Output:
-- customer_name | revenue
-- --------------+----------
-- Esha Retail   | 117300.00
-- Asha Traders  | 117200.00
-- Bharat Stores | 40100.00
-- Ganesh Rao    | 39000.00
-- Chitra Mart   | 5500.00

-- Explanation:
-- Join -> filter delivered -> group by customer

-- ==================================================
-- Problem 69: Show average marks per student.
-- Topic: students, enrollments
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT s.student_name, ROUND(AVG(e.marks),2) AS average_marks FROM students s JOIN enrollments e USING(student_id) GROUP BY s.student_id, s.student_name ORDER BY average_marks DESC, s.student_name;

-- Expected Output:
-- student_name | average_marks
-- -------------+--------------
-- Bhavya       | 88.50
-- Deepika      | 86.50
-- Aarav        | 82.00
-- Charan       | 77.33
-- Fathima      | 72.00
-- Eshan        | 45.00

-- Explanation:
-- Join -> group -> average

-- ==================================================
-- Problem 70: Count distinct customers per product category.
-- Topic: products, orders, order_items
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT p.category, COUNT(DISTINCT o.customer_id) AS buyers FROM products p JOIN order_items i USING(product_id) JOIN orders o USING(order_id) GROUP BY p.category ORDER BY p.category;

-- Expected Output:
-- category    | buyers
-- ------------+-------
-- Electronics | 3
-- Furniture   | 4
-- Stationery  | 2

-- Explanation:
-- Join -> count unique customers

-- ==================================================
-- Problem 71: Find departments with more than two employees.
-- Topic: employees
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT department_id, COUNT(*) AS n FROM employees GROUP BY department_id HAVING COUNT(*) > 2 ORDER BY department_id;

-- Expected Output:
-- department_id | n
-- --------------+--
-- 1             | 4
-- 2             | 3
-- 3             | 3

-- Explanation:
-- Group -> filter groups

-- ==================================================
-- Problem 72: Find departments with average salary above 70000.
-- Topic: employees
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT department_id, ROUND(AVG(salary),2) AS average_salary FROM employees GROUP BY department_id HAVING AVG(salary) > 70000 ORDER BY department_id;

-- Expected Output:
-- department_id | average_salary
-- --------------+---------------
-- 1             | 92000.00

-- Explanation:
-- Group -> average -> filter with HAVING

-- ==================================================
-- Problem 73: Find customers with at least two delivered orders.
-- Topic: orders
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT customer_id, COUNT(*) AS delivered_orders FROM orders WHERE status='Delivered' GROUP BY customer_id HAVING COUNT(*) >= 2 ORDER BY customer_id;

-- Expected Output:
-- customer_id | delivered_orders
-- ------------+-----------------
-- 1           | 3
-- 2           | 2
-- 5           | 2

-- Explanation:
-- Filter rows -> group -> filter groups

-- ==================================================
-- Problem 74: Find orders whose total exceeds 20000.
-- Topic: order_items
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT order_id, SUM(quantity*unit_price) AS total FROM order_items GROUP BY order_id HAVING total > 20000 ORDER BY total DESC, order_id;

-- Expected Output:
-- order_id | total
-- ---------+----------
-- 1006     | 108000.00
-- 1001     | 56200.00
-- 1009     | 55000.00
-- 1008     | 39000.00
-- 1002     | 30000.00

-- Explanation:
-- Sum per order -> keep large totals

-- ==================================================
-- Problem 75: Find courses with more than two students.
-- Topic: courses, enrollments
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT c.course_name, COUNT(*) AS n FROM courses c JOIN enrollments e USING(course_id) GROUP BY c.course_id, c.course_name HAVING COUNT(*) > 2 ORDER BY n DESC, c.course_name;

-- Expected Output:
-- course_name        | n
-- -------------------+--
-- SQL Fundamentals   | 5
-- Python Programming | 4
-- Statistics         | 3

-- Explanation:
-- Join -> group -> HAVING

-- ==================================================
-- Problem 76: Find employees earning above the company average.
-- Topic: employees
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_name, salary FROM employees WHERE salary > (SELECT AVG(salary) FROM employees) ORDER BY salary DESC, employee_id;

-- Expected Output:
-- employee_name | salary
-- --------------+----------
-- Anita Rao     | 120000.00
-- Vikram Singh  | 90000.00
-- Rahul Sharma  | 85000.00
-- Arjun Reddy   | 85000.00
-- Suresh Kumar  | 78000.00

-- Explanation:
-- Compute the average -> compare each row

-- ==================================================
-- Problem 77: Find the second-highest salary.
-- Topic: employees
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT MAX(salary) AS second_highest FROM employees WHERE salary < (SELECT MAX(salary) FROM employees);

-- Expected Output:
-- second_highest
-- --------------
-- 90000.00

-- Explanation:
-- Find the maximum -> take the maximum below it

-- Alternative:
-- SELECT DISTINCT salary AS second_highest FROM employees ORDER BY salary DESC LIMIT 1 OFFSET 1;

-- ==================================================
-- Problem 78: Find the third-highest salary.
-- Topic: employees
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT DISTINCT salary AS third_highest FROM employees ORDER BY salary DESC LIMIT 1 OFFSET 2;

-- Expected Output:
-- third_highest
-- -------------
-- 85000.00

-- Explanation:
-- Distinct salaries -> sort -> skip two

-- ==================================================
-- Problem 79: Find the most expensive product.
-- Topic: products
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT product_name, price FROM products WHERE price = (SELECT MAX(price) FROM products);

-- Expected Output:
-- product_name | price
-- -------------+---------
-- Laptop       | 55000.00

-- Explanation:
-- Subquery returns the maximum -> match it

-- ==================================================
-- Problem 80: Find employees working in Mumbai-based departments.
-- Topic: departments, employees
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_name FROM employees WHERE department_id IN (SELECT department_id FROM departments WHERE location='Mumbai') ORDER BY employee_id;

-- Expected Output:
-- employee_name
-- -------------
-- Vikram Singh
-- Sneha Iyer
-- Farhan Ali

-- Explanation:
-- Find department ids -> match with IN

-- Alternative:
-- SELECT e.employee_name FROM employees e JOIN departments d USING(department_id) WHERE d.location='Mumbai' ORDER BY e.employee_id;

-- ==================================================
-- Problem 81: Find students who scored above the average mark in any course.
-- Topic: students, enrollments
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT DISTINCT s.student_name FROM students s JOIN enrollments e USING(student_id) WHERE e.marks > (SELECT AVG(marks) FROM enrollments) ORDER BY s.student_name;

-- Expected Output:
-- student_name
-- ------------
-- Aarav
-- Bhavya
-- Charan
-- Deepika

-- Explanation:
-- Average all marks -> keep higher ones

-- ==================================================
-- Problem 82: Find customers who bought Electronics.
-- Topic: customers, products, orders, order_items
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT customer_name FROM customers WHERE customer_id IN (SELECT o.customer_id FROM orders o JOIN order_items i USING(order_id) JOIN products p USING(product_id) WHERE p.category='Electronics') ORDER BY customer_id;

-- Expected Output:
-- customer_name
-- -------------
-- Asha Traders
-- Bharat Stores
-- Esha Retail

-- Explanation:
-- Find buying customer ids -> match

-- ==================================================
-- Problem 83: Find products cheaper than the average of their catalogue.
-- Topic: products
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT product_name, price FROM products WHERE price < (SELECT AVG(price) FROM products) ORDER BY price;

-- Expected Output:
-- product_name | price
-- -------------+--------
-- Notebook     | 80.00
-- Pen Pack     | 150.00
-- Mouse        | 600.00
-- Keyboard     | 1200.00
-- Office Chair | 7500.00

-- Explanation:
-- Compare with the overall average

-- ==================================================
-- Problem 84: Find the customer who placed the first order.
-- Topic: customers, orders
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT c.customer_name, o.order_date FROM customers c JOIN orders o USING(customer_id) WHERE o.order_date = (SELECT MIN(order_date) FROM orders);

-- Expected Output:
-- customer_name | order_date
-- --------------+-----------
-- Asha Traders  | 2025-01-12

-- Explanation:
-- Find earliest date -> join

-- ==================================================
-- Problem 85: Label employees by salary band.
-- Topic: employees
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_name, CASE WHEN salary>=85000 THEN 'A' WHEN salary>=65000 THEN 'B' ELSE 'C' END AS band FROM employees ORDER BY employee_id;

-- Expected Output:
-- employee_name | band
-- --------------+-----
-- Anita Rao     | A
-- Rahul Sharma  | A
-- Kamal Basha   | B
-- Priya Nair    | B
-- Vikram Singh  | A
-- Sneha Iyer    | C
-- Arjun Reddy   | A
-- Meera Das     | C
-- Farhan Ali    | C
-- Divya Menon   | B
-- Suresh Kumar  | B
-- Neha Gupta    | C

-- Explanation:
-- Test conditions from high to low

-- ==================================================
-- Problem 86: Grade each enrollment.
-- Topic: enrollments
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT enrollment_id, CASE WHEN marks IS NULL THEN 'Pending' WHEN marks>=85 THEN 'Distinction' WHEN marks>=50 THEN 'Pass' ELSE 'Fail' END AS result FROM enrollments ORDER BY enrollment_id;

-- Expected Output:
-- enrollment_id | result
-- --------------+------------
-- 1             | Distinction
-- 2             | Pass
-- 3             | Distinction
-- 4             | Pass
-- 5             | Pass
-- 6             | Distinction
-- 7             | Pass
-- 8             | Distinction
-- 9             | Distinction
-- 10            | Fail
-- 11            | Pending
-- 12            | Pass

-- Explanation:
-- Handle NULL first -> then ranges

-- ==================================================
-- Problem 87: Count orders by status in one row.
-- Topic: orders
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT SUM(status='Delivered') AS delivered, SUM(status='Pending') AS pending, SUM(status='Cancelled') AS cancelled FROM orders;

-- Expected Output:
-- delivered | pending | cancelled
-- ----------+---------+----------
-- 9         | 2       | 1

-- Explanation:
-- Each condition gives 1 or 0 -> sum

-- Alternative:
-- SELECT SUM(CASE WHEN status='Delivered' THEN 1 ELSE 0 END) AS delivered, SUM(CASE WHEN status='Pending' THEN 1 ELSE 0 END) AS pending, SUM(CASE WHEN status='Cancelled' THEN 1 ELSE 0 END) AS cancelled FROM orders;

-- ==================================================
-- Problem 88: Show stock status per product.
-- Topic: products
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT product_name, CASE WHEN stock=0 THEN 'Out' WHEN stock<20 THEN 'Low' ELSE 'OK' END AS stock_status FROM products ORDER BY product_id;

-- Expected Output:
-- product_name | stock_status
-- -------------+-------------
-- Laptop       | Low
-- Mouse        | OK
-- Keyboard     | OK
-- Office Chair | OK
-- Desk         | Low
-- Notebook     | OK
-- Pen Pack     | Out
-- Monitor      | OK

-- Explanation:
-- Classify by stock level

-- ==================================================
-- Problem 89: Count passes and fails per course.
-- Topic: enrollments
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT course_id, SUM(CASE WHEN marks>=50 THEN 1 ELSE 0 END) AS passed, SUM(CASE WHEN marks<50 THEN 1 ELSE 0 END) AS failed FROM enrollments GROUP BY course_id ORDER BY course_id;

-- Expected Output:
-- course_id | passed | failed
-- ----------+--------+-------
-- 1         | 5      | 0
-- 2         | 3      | 0
-- 3         | 2      | 1

-- Explanation:
-- Group -> conditional sums -> NULL marks count in neither

-- ==================================================
-- Problem 90: Order statuses with Pending first, then others.
-- Topic: orders
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT order_id, status FROM orders ORDER BY CASE status WHEN 'Pending' THEN 1 WHEN 'Cancelled' THEN 2 ELSE 3 END, order_id;

-- Expected Output:
-- order_id | status
-- ---------+----------
-- 1010     | Pending
-- 1012     | Pending
-- 1005     | Cancelled
-- 1001     | Delivered
-- 1002     | Delivered
-- 1003     | Delivered
-- 1004     | Delivered
-- 1006     | Delivered
-- 1007     | Delivered
-- 1008     | Delivered
-- 1009     | Delivered
-- 1011     | Delivered

-- Explanation:
-- Map status to a sort number

-- ==================================================
-- Problem 91: Find salaries that occur more than once.
-- Topic: employees
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT salary, COUNT(*) AS occurrences FROM employees GROUP BY salary HAVING COUNT(*)>1 ORDER BY salary;

-- Expected Output:
-- salary   | occurrences
-- ---------+------------
-- 55000.00 | 2
-- 85000.00 | 2

-- Explanation:
-- Group by salary -> keep repeats

-- ==================================================
-- Problem 92: List employees who share a salary.
-- Topic: employees
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT DISTINCT a.employee_name, a.salary FROM employees a JOIN employees b ON b.salary=a.salary AND b.employee_id<>a.employee_id ORDER BY a.salary, a.employee_name;

-- Expected Output:
-- employee_name | salary
-- --------------+---------
-- Farhan Ali    | 55000.00
-- Sneha Iyer    | 55000.00
-- Arjun Reddy   | 85000.00
-- Rahul Sharma  | 85000.00

-- Explanation:
-- Self join on salary -> exclude self

-- ==================================================
-- Problem 93: Find cities shared by several customers.
-- Topic: customers
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT city, COUNT(*) AS n FROM customers GROUP BY city HAVING COUNT(*)>1 ORDER BY city;

-- Expected Output:
-- city      | n
-- ----------+--
-- Bengaluru | 2
-- Chennai   | 2

-- Explanation:
-- Group -> HAVING

-- ==================================================
-- Problem 94: Find duplicate names in a combined list of employee and customer cities.
-- Topic: employees, customers
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT city, COUNT(*) AS n FROM (SELECT city FROM employees WHERE city IS NOT NULL UNION ALL SELECT city FROM customers) t GROUP BY city HAVING COUNT(*)>2 ORDER BY n DESC, city;

-- Expected Output:
-- city      | n
-- ----------+--
-- Bengaluru | 5
-- Chennai   | 4
-- Hyderabad | 3
-- Mumbai    | 3

-- Explanation:
-- Stack both lists with UNION ALL -> group -> keep frequent

-- ==================================================
-- Problem 95: Find engineers hired after 2021 earning at least 80000.
-- Topic: departments, employees
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT e.employee_name FROM employees e JOIN departments d USING(department_id) WHERE d.department_name='Engineering' AND e.hire_date>='2022-01-01' AND e.salary>=80000 ORDER BY e.employee_id;

-- Expected Output:
-- employee_name
-- -------------
-- Arjun Reddy

-- Explanation:
-- Join -> apply three conditions

-- ==================================================
-- Problem 96: Find delivered orders placed in the first quarter of 2025.
-- Topic: orders
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT order_id, order_date FROM orders WHERE status='Delivered' AND order_date>='2025-01-01' AND order_date<'2025-04-01' ORDER BY order_id;

-- Expected Output:
-- order_id | order_date
-- ---------+-----------
-- 1001     | 2025-01-12
-- 1002     | 2025-01-25
-- 1003     | 2025-02-03
-- 1004     | 2025-02-18
-- 1006     | 2025-03-15

-- Explanation:
-- Filter status and date range

-- ==================================================
-- Problem 97: Find Electronics or Furniture items priced 1000 to 15000 with stock.
-- Topic: products
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT product_name, price FROM products WHERE category IN ('Electronics','Furniture') AND price BETWEEN 1000 AND 15000 AND stock>0 ORDER BY price;

-- Expected Output:
-- product_name | price
-- -------------+---------
-- Keyboard     | 1200.00
-- Office Chair | 7500.00
-- Desk         | 12000.00
-- Monitor      | 14000.00

-- Explanation:
-- Combine IN, BETWEEN and a stock test

-- ==================================================
-- Problem 98: Find students from Bengaluru or Anantapur admitted before 2024.
-- Topic: students
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT student_name, city FROM students WHERE city IN ('Bengaluru','Anantapur') AND admission_date<'2024-01-01' ORDER BY student_id;

-- Expected Output:
-- student_name | city
-- -------------+----------
-- Aarav        | Bengaluru
-- Bhavya       | Anantapur

-- Explanation:
-- City list plus date condition

-- ==================================================
-- Problem 99: Show monthly order counts.
-- Topic: orders
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT DATE_FORMAT(order_date,'%Y-%m') AS month_key, COUNT(*) AS n FROM orders GROUP BY month_key ORDER BY month_key;

-- Expected Output:
-- month_key | n
-- ----------+--
-- 2025-01   | 2
-- 2025-02   | 2
-- 2025-03   | 2
-- 2025-04   | 2
-- 2025-05   | 2
-- 2025-06   | 2

-- Explanation:
-- Format month -> group -> count

-- ==================================================
-- Problem 100: Show the best-selling product by units.
-- Topic: products, orders, order_items
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT p.product_name, SUM(i.quantity) AS units FROM products p JOIN order_items i USING(product_id) JOIN orders o USING(order_id) WHERE o.status='Delivered' GROUP BY p.product_id, p.product_name ORDER BY units DESC, p.product_name LIMIT 1;

-- Expected Output:
-- product_name | units
-- -------------+------
-- Notebook     | 50

-- Explanation:
-- Delivered items -> sum units -> top one

-- ==================================================
-- Problem 101: Find the city with the highest delivered revenue.
-- Topic: customers, orders, order_items
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT c.city, SUM(i.quantity*i.unit_price) AS revenue FROM customers c JOIN orders o USING(customer_id) JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY c.city ORDER BY revenue DESC LIMIT 1;

-- Expected Output:
-- city      | revenue
-- ----------+----------
-- Bengaluru | 234500.00

-- Explanation:
-- Join -> group by city -> top one

-- ==================================================
-- Problem 102: Show the number of courses and total credits per student.
-- Topic: students, courses, enrollments
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT s.student_name, COUNT(c.course_id) AS courses, COALESCE(SUM(c.credits),0) AS credits FROM students s LEFT JOIN enrollments e USING(student_id) LEFT JOIN courses c USING(course_id) GROUP BY s.student_id, s.student_name ORDER BY s.student_id;

-- Expected Output:
-- student_name | courses | credits
-- -------------+---------+--------
-- Aarav        | 2       | 7
-- Bhavya       | 2       | 6
-- Charan       | 3       | 10
-- Deepika      | 2       | 7
-- Eshan        | 2       | 7
-- Fathima      | 1       | 3
-- Gokul        | 0       | 0

-- Explanation:
-- Left joins keep all students -> count and sum

-- ==================================================
-- Problem 103: Show each manager's team salary total.
-- Topic: employees
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT m.employee_name AS manager, COUNT(*) AS team_size, SUM(e.salary) AS team_salary FROM employees e JOIN employees m ON m.employee_id=e.manager_id GROUP BY m.employee_id, m.employee_name ORDER BY team_salary DESC;

-- Expected Output:
-- manager      | team_size | team_salary
-- -------------+-----------+------------
-- Anita Rao    | 5         | 355000.00
-- Rahul Sharma | 2         | 163000.00
-- Kamal Basha  | 2         | 137000.00
-- Vikram Singh | 2         | 110000.00

-- Explanation:
-- Self join -> group by manager

-- ==================================================
-- Problem 104: Show revenue per order status.
-- Topic: orders, order_items
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT o.status, SUM(i.quantity*i.unit_price) AS amount FROM orders o JOIN order_items i USING(order_id) GROUP BY o.status ORDER BY o.status;

-- Expected Output:
-- status    | amount
-- ----------+----------
-- Cancelled | 12000.00
-- Delivered | 319100.00
-- Pending   | 10300.00

-- Explanation:
-- Join items -> group by status

-- ==================================================
-- Problem 105: Find orders with more than one product line.
-- Topic: order_items
-- Difficulty: Intermediate
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT order_id, COUNT(*) AS line_count FROM order_items GROUP BY order_id HAVING COUNT(*)>1 ORDER BY order_id;

-- Expected Output:
-- order_id | line_count
-- ---------+-----------
-- 1001     | 2
-- 1003     | 2
-- 1007     | 2
-- 1008     | 2
-- 1011     | 2

-- Explanation:
-- Count lines per order -> keep more than one
