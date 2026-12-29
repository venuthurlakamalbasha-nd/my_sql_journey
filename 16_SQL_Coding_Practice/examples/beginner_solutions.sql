-- Beginner solutions (MySQL 8.0)
USE sql_journey;

-- ==================================================
-- Problem 1: Show all employees.
-- Topic: employees
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_id, employee_name, salary FROM employees ORDER BY employee_id;

-- Expected Output:
-- employee_id | employee_name | salary
-- ------------+---------------+----------
-- 1           | Anita Rao     | 120000.00
-- 2           | Rahul Sharma  | 85000.00
-- 3           | Kamal Basha   | 70000.00
-- 4           | Priya Nair    | 65000.00
-- 5           | Vikram Singh  | 90000.00
-- 6           | Sneha Iyer    | 55000.00
-- 7           | Arjun Reddy   | 85000.00
-- 8           | Meera Das     | 60000.00
-- 9           | Farhan Ali    | 55000.00
-- 10          | Divya Menon   | 72000.00
-- 11          | Suresh Kumar  | 78000.00
-- 12          | Neha Gupta    | 50000.00

-- Explanation:
-- Read employees -> pick three columns -> sort by id

-- ==================================================
-- Problem 2: List product names and prices.
-- Topic: products
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT product_name, price FROM products ORDER BY product_id;

-- Expected Output:
-- product_name | price
-- -------------+---------
-- Laptop       | 55000.00
-- Mouse        | 600.00
-- Keyboard     | 1200.00
-- Office Chair | 7500.00
-- Desk         | 12000.00
-- Notebook     | 80.00
-- Pen Pack     | 150.00
-- Monitor      | 14000.00

-- Explanation:
-- Read products -> select two columns -> sort by id

-- ==================================================
-- Problem 3: Show all customers with their city.
-- Topic: customers
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT customer_name, city FROM customers ORDER BY customer_id;

-- Expected Output:
-- customer_name | city
-- --------------+----------
-- Asha Traders  | Bengaluru
-- Bharat Stores | Mumbai
-- Chitra Mart   | Chennai
-- Deepak Jain   | Delhi
-- Esha Retail   | Bengaluru
-- Ganesh Rao    | Hyderabad
-- Harini S      | Chennai
-- Imran Khan    | Pune

-- Explanation:
-- Read customers -> select columns -> sort by id

-- ==================================================
-- Problem 4: List all courses with credits.
-- Topic: courses
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT course_name, credits FROM courses ORDER BY course_id;

-- Expected Output:
-- course_name        | credits
-- -------------------+--------
-- SQL Fundamentals   | 3
-- Python Programming | 4
-- Statistics         | 3
-- Machine Learning   | 4

-- Explanation:
-- Read courses -> select columns -> sort

-- ==================================================
-- Problem 5: Show department names and locations.
-- Topic: departments
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT department_name, location FROM departments ORDER BY department_name;

-- Expected Output:
-- department_name | location
-- ----------------+----------
-- Data Analytics  | Hyderabad
-- Engineering     | Bengaluru
-- Human Resources | Chennai
-- Legal           | Delhi
-- Sales           | Mumbai

-- Explanation:
-- Read departments -> sort by name

-- ==================================================
-- Problem 6: Find employees earning more than 75000.
-- Topic: employees
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_name, salary FROM employees WHERE salary > 75000 ORDER BY salary DESC, employee_id;

-- Expected Output:
-- employee_name | salary
-- --------------+----------
-- Anita Rao     | 120000.00
-- Vikram Singh  | 90000.00
-- Rahul Sharma  | 85000.00
-- Arjun Reddy   | 85000.00
-- Suresh Kumar  | 78000.00

-- Explanation:
-- Filter salary -> sort high to low

-- ==================================================
-- Problem 7: Find employees in department 3.
-- Topic: employees
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_name FROM employees WHERE department_id = 3 ORDER BY employee_id;

-- Expected Output:
-- employee_name
-- -------------
-- Vikram Singh
-- Sneha Iyer
-- Farhan Ali

-- Explanation:
-- Filter department -> sort

-- ==================================================
-- Problem 8: Find products priced under 1000.
-- Topic: products
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT product_name, price FROM products WHERE price < 1000 ORDER BY price;

-- Expected Output:
-- product_name | price
-- -------------+-------
-- Notebook     | 80.00
-- Pen Pack     | 150.00
-- Mouse        | 600.00

-- Explanation:
-- Filter price -> sort ascending

-- ==================================================
-- Problem 9: Find customers from Chennai.
-- Topic: customers
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT customer_name FROM customers WHERE city = 'Chennai' ORDER BY customer_id;

-- Expected Output:
-- customer_name
-- -------------
-- Chitra Mart
-- Harini S

-- Explanation:
-- Filter city -> sort

-- ==================================================
-- Problem 10: Find students older than 21.
-- Topic: students
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT student_name, age FROM students WHERE age > 21 ORDER BY age DESC, student_name;

-- Expected Output:
-- student_name | age
-- -------------+----
-- Eshan        | 23
-- Charan       | 22

-- Explanation:
-- Filter age -> sort

-- ==================================================
-- Problem 11: Find orders that are still pending.
-- Topic: orders
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT order_id, order_date FROM orders WHERE status = 'Pending' ORDER BY order_id;

-- Expected Output:
-- order_id | order_date
-- ---------+-----------
-- 1010     | 2025-05-30
-- 1012     | 2025-06-27

-- Explanation:
-- Filter status -> sort

-- ==================================================
-- Problem 12: Find employees hired in 2023.
-- Topic: employees
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_name, hire_date FROM employees WHERE hire_date >= '2023-01-01' AND hire_date < '2024-01-01' ORDER BY hire_date;

-- Expected Output:
-- employee_name | hire_date
-- --------------+-----------
-- Kamal Basha   | 2023-01-10
-- Sneha Iyer    | 2023-06-05
-- Suresh Kumar  | 2023-08-21

-- Explanation:
-- Use a half-open date range -> sort by date

-- Alternative:
-- SELECT employee_name, hire_date FROM employees WHERE YEAR(hire_date)=2023 ORDER BY hire_date;

-- ==================================================
-- Problem 13: List distinct customer cities.
-- Topic: customers
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT DISTINCT city FROM customers ORDER BY city;

-- Expected Output:
-- city
-- ---------
-- Bengaluru
-- Chennai
-- Delhi
-- Hyderabad
-- Mumbai
-- Pune

-- Explanation:
-- Take the city column -> remove duplicates -> sort

-- Alternative:
-- SELECT city FROM customers GROUP BY city ORDER BY city;

-- ==================================================
-- Problem 14: List distinct product categories.
-- Topic: products
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT DISTINCT category FROM products ORDER BY category;

-- Expected Output:
-- category
-- -----------
-- Electronics
-- Furniture
-- Stationery

-- Explanation:
-- Select category -> deduplicate -> sort

-- ==================================================
-- Problem 15: List distinct order statuses.
-- Topic: orders
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT DISTINCT status FROM orders ORDER BY status;

-- Expected Output:
-- status
-- ---------
-- Cancelled
-- Delivered
-- Pending

-- Explanation:
-- Select status -> deduplicate -> sort

-- ==================================================
-- Problem 16: List distinct months that had orders.
-- Topic: orders
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT DISTINCT MONTH(order_date) AS month_no FROM orders ORDER BY month_no;

-- Expected Output:
-- month_no
-- --------
-- 1
-- 2
-- 3
-- 4
-- 5
-- 6

-- Explanation:
-- Extract month -> deduplicate -> sort

-- ==================================================
-- Problem 17: List employees from highest to lowest salary.
-- Topic: employees
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_name, salary FROM employees ORDER BY salary DESC, employee_name;

-- Expected Output:
-- employee_name | salary
-- --------------+----------
-- Anita Rao     | 120000.00
-- Vikram Singh  | 90000.00
-- Arjun Reddy   | 85000.00
-- Rahul Sharma  | 85000.00
-- Suresh Kumar  | 78000.00
-- Divya Menon   | 72000.00
-- Kamal Basha   | 70000.00
-- Priya Nair    | 65000.00
-- Meera Das     | 60000.00
-- Farhan Ali    | 55000.00
-- Sneha Iyer    | 55000.00
-- Neha Gupta    | 50000.00

-- Explanation:
-- Sort by salary descending -> break ties by name

-- ==================================================
-- Problem 18: List students by admission date, newest first.
-- Topic: students
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT student_name, admission_date FROM students ORDER BY admission_date DESC, student_name;

-- Expected Output:
-- student_name | admission_date
-- -------------+---------------
-- Fathima      | 2024-08-01
-- Gokul        | 2024-08-01
-- Aarav        | 2023-08-01
-- Bhavya       | 2023-08-01
-- Deepika      | 2023-08-01
-- Charan       | 2022-08-01
-- Eshan        | 2022-08-01

-- Explanation:
-- Sort by date descending -> then name

-- ==================================================
-- Problem 19: List products by category, then price descending.
-- Topic: products
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT category, product_name, price FROM products ORDER BY category, price DESC;

-- Expected Output:
-- category    | product_name | price
-- ------------+--------------+---------
-- Electronics | Laptop       | 55000.00
-- Electronics | Monitor      | 14000.00
-- Electronics | Keyboard     | 1200.00
-- Electronics | Mouse        | 600.00
-- Furniture   | Desk         | 12000.00
-- Furniture   | Office Chair | 7500.00
-- Stationery  | Pen Pack     | 150.00
-- Stationery  | Notebook     | 80.00

-- Explanation:
-- Sort by two columns

-- ==================================================
-- Problem 20: Show the three most expensive products.
-- Topic: products
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT product_name, price FROM products ORDER BY price DESC LIMIT 3;

-- Expected Output:
-- product_name | price
-- -------------+---------
-- Laptop       | 55000.00
-- Monitor      | 14000.00
-- Desk         | 12000.00

-- Explanation:
-- Sort by price -> keep three rows

-- ==================================================
-- Problem 21: Show the five earliest orders.
-- Topic: orders
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT order_id, order_date FROM orders ORDER BY order_date, order_id LIMIT 5;

-- Expected Output:
-- order_id | order_date
-- ---------+-----------
-- 1001     | 2025-01-12
-- 1002     | 2025-01-25
-- 1003     | 2025-02-03
-- 1004     | 2025-02-18
-- 1005     | 2025-03-07

-- Explanation:
-- Sort by date -> limit five

-- ==================================================
-- Problem 22: Show the youngest student.
-- Topic: students
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT student_name, age FROM students ORDER BY age, student_id LIMIT 1;

-- Expected Output:
-- student_name | age
-- -------------+----
-- Gokul        | 19

-- Explanation:
-- Sort by age -> take one

-- ==================================================
-- Problem 23: Show employees ranked 4th to 6th by id.
-- Topic: employees
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_id, employee_name FROM employees ORDER BY employee_id LIMIT 3 OFFSET 3;

-- Expected Output:
-- employee_id | employee_name
-- ------------+--------------
-- 4           | Priya Nair
-- 5           | Vikram Singh
-- 6           | Sneha Iyer

-- Explanation:
-- Sort by id -> skip three -> take three

-- ==================================================
-- Problem 24: Find employees with salary between 55000 and 70000.
-- Topic: employees
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_name, salary FROM employees WHERE salary BETWEEN 55000 AND 70000 ORDER BY salary, employee_id;

-- Expected Output:
-- employee_name | salary
-- --------------+---------
-- Sneha Iyer    | 55000.00
-- Farhan Ali    | 55000.00
-- Meera Das     | 60000.00
-- Priya Nair    | 65000.00
-- Kamal Basha   | 70000.00

-- Explanation:
-- Apply inclusive range -> sort

-- Alternative:
-- SELECT employee_name, salary FROM employees WHERE salary >= 55000 AND salary <= 70000 ORDER BY salary, employee_id;

-- ==================================================
-- Problem 25: Find customers from Mumbai, Delhi or Pune.
-- Topic: customers
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT customer_name, city FROM customers WHERE city IN ('Mumbai','Delhi','Pune') ORDER BY customer_id;

-- Expected Output:
-- customer_name | city
-- --------------+-------
-- Bharat Stores | Mumbai
-- Deepak Jain   | Delhi
-- Imran Khan    | Pune

-- Explanation:
-- Match city against a list

-- ==================================================
-- Problem 26: Find products not in Electronics.
-- Topic: products
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT product_name, category FROM products WHERE category NOT IN ('Electronics') ORDER BY product_id;

-- Expected Output:
-- product_name | category
-- -------------+-----------
-- Office Chair | Furniture
-- Desk         | Furniture
-- Notebook     | Stationery
-- Pen Pack     | Stationery

-- Explanation:
-- Exclude one category

-- ==================================================
-- Problem 27: Find employees whose name starts with A.
-- Topic: employees
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_name FROM employees WHERE employee_name LIKE 'A%' ORDER BY employee_name;

-- Expected Output:
-- employee_name
-- -------------
-- Anita Rao
-- Arjun Reddy

-- Explanation:
-- Pattern A followed by anything

-- ==================================================
-- Problem 28: Find customers whose name contains 'ar'.
-- Topic: customers
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT customer_name FROM customers WHERE customer_name LIKE '%ar%' ORDER BY customer_name;

-- Expected Output:
-- customer_name
-- -------------
-- Bharat Stores
-- Chitra Mart
-- Harini S

-- Explanation:
-- Wildcard on both sides

-- ==================================================
-- Problem 29: Find students whose city is unknown.
-- Topic: students
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT student_name FROM students WHERE city IS NULL;

-- Expected Output:
-- student_name
-- ------------
-- Eshan

-- Explanation:
-- Test with IS NULL

-- ==================================================
-- Problem 30: Find customers that have an email.
-- Topic: customers
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT customer_name, email FROM customers WHERE email IS NOT NULL ORDER BY customer_id;

-- Expected Output:
-- customer_name | email
-- --------------+-------------------
-- Asha Traders  | asha@example.com
-- Bharat Stores | bharat@example.com
-- Deepak Jain   | deepak@example.com
-- Esha Retail   | esha@example.com
-- Ganesh Rao    | ganesh@example.com
-- Imran Khan    | imran@example.com

-- Explanation:
-- Test with IS NOT NULL

-- ==================================================
-- Problem 31: Find enrollments not yet graded.
-- Topic: enrollments
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT enrollment_id, student_id, course_id FROM enrollments WHERE marks IS NULL;

-- Expected Output:
-- enrollment_id | student_id | course_id
-- --------------+------------+----------
-- 11            | 5          | 2

-- Explanation:
-- Test marks for NULL

-- ==================================================
-- Problem 32: Calculate the stock value of each product.
-- Topic: products
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT product_name, price * stock AS stock_value FROM products ORDER BY product_id;

-- Expected Output:
-- product_name | stock_value
-- -------------+------------
-- Laptop       | 825000.00
-- Mouse        | 120000.00
-- Keyboard     | 144000.00
-- Office Chair | 225000.00
-- Desk         | 120000.00
-- Notebook     | 40000.00
-- Pen Pack     | 0.00
-- Monitor      | 350000.00

-- Explanation:
-- Multiply price by stock -> name the column

-- ==================================================
-- Problem 33: Show annual salary of each employee.
-- Topic: employees
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_name, salary * 12 AS annual_salary FROM employees ORDER BY employee_id;

-- Expected Output:
-- employee_name | annual_salary
-- --------------+--------------
-- Anita Rao     | 1440000.00
-- Rahul Sharma  | 1020000.00
-- Kamal Basha   | 840000.00
-- Priya Nair    | 780000.00
-- Vikram Singh  | 1080000.00
-- Sneha Iyer    | 660000.00
-- Arjun Reddy   | 1020000.00
-- Meera Das     | 720000.00
-- Farhan Ali    | 660000.00
-- Divya Menon   | 864000.00
-- Suresh Kumar  | 936000.00
-- Neha Gupta    | 600000.00

-- Explanation:
-- Multiply by twelve

-- ==================================================
-- Problem 34: Find out-of-stock products or products above 50000.
-- Topic: products
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT product_name, price, stock FROM products WHERE stock = 0 OR price > 50000 ORDER BY product_id;

-- Expected Output:
-- product_name | price    | stock
-- -------------+----------+------
-- Laptop       | 55000.00 | 15
-- Pen Pack     | 150.00   | 0

-- Explanation:
-- Two conditions joined by OR

-- ==================================================
-- Problem 35: Show student names in upper case.
-- Topic: students
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT UPPER(student_name) AS student_name FROM students ORDER BY student_id;

-- Expected Output:
-- student_name
-- ------------
-- AARAV
-- BHAVYA
-- CHARAN
-- DEEPIKA
-- ESHAN
-- FATHIMA
-- GOKUL

-- Explanation:
-- Apply UPPER to each name

-- ==================================================
-- Problem 36: Show each customer name and its length.
-- Topic: customers
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT customer_name, CHAR_LENGTH(customer_name) AS length_chars FROM customers ORDER BY customer_id;

-- Expected Output:
-- customer_name | length_chars
-- --------------+-------------
-- Asha Traders  | 12
-- Bharat Stores | 13
-- Chitra Mart   | 11
-- Deepak Jain   | 11
-- Esha Retail   | 11
-- Ganesh Rao    | 10
-- Harini S      | 8
-- Imran Khan    | 10

-- Explanation:
-- Count characters

-- ==================================================
-- Problem 37: Combine department name and location.
-- Topic: departments
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT CONCAT(department_name, ' - ', location) AS label FROM departments ORDER BY department_id;

-- Expected Output:
-- label
-- --------------------------
-- Engineering - Bengaluru
-- Data Analytics - Hyderabad
-- Sales - Mumbai
-- Human Resources - Chennai
-- Legal - Delhi

-- Explanation:
-- Concatenate with a separator

-- ==================================================
-- Problem 38: Extract each employee's email domain.
-- Topic: employees
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_name, SUBSTRING_INDEX(email,'@',-1) AS domain_name FROM employees ORDER BY employee_id LIMIT 5;

-- Expected Output:
-- employee_name | domain_name
-- --------------+------------
-- Anita Rao     | example.com
-- Rahul Sharma  | example.com
-- Kamal Basha   | example.com
-- Priya Nair    | example.com
-- Vikram Singh  | example.com

-- Explanation:
-- Take text after the @ sign

-- ==================================================
-- Problem 39: Show a three-letter code for each course.
-- Topic: courses
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT course_name, UPPER(LEFT(course_name,3)) AS code FROM courses ORDER BY course_id;

-- Expected Output:
-- course_name        | code
-- -------------------+-----
-- SQL Fundamentals   | SQL
-- Python Programming | PYT
-- Statistics         | STA
-- Machine Learning   | MAC

-- Explanation:
-- Take three characters -> upper-case them

-- ==================================================
-- Problem 40: Show product prices with 18 percent tax, rounded.
-- Topic: products
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT product_name, ROUND(price * 1.18, 2) AS price_with_tax FROM products ORDER BY product_id;

-- Expected Output:
-- product_name | price_with_tax
-- -------------+---------------
-- Laptop       | 64900.00
-- Mouse        | 708.00
-- Keyboard     | 1416.00
-- Office Chair | 8850.00
-- Desk         | 14160.00
-- Notebook     | 94.40
-- Pen Pack     | 177.00
-- Monitor      | 16520.00

-- Explanation:
-- Multiply -> round to two places

-- ==================================================
-- Problem 41: Show the joining year of each employee.
-- Topic: employees
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_name, YEAR(hire_date) AS join_year FROM employees ORDER BY join_year, employee_id;

-- Expected Output:
-- employee_name | join_year
-- --------------+----------
-- Anita Rao     | 2019
-- Vikram Singh  | 2020
-- Rahul Sharma  | 2021
-- Meera Das     | 2021
-- Priya Nair    | 2022
-- Arjun Reddy   | 2022
-- Kamal Basha   | 2023
-- Sneha Iyer    | 2023
-- Suresh Kumar  | 2023
-- Farhan Ali    | 2024
-- Divya Menon   | 2024
-- Neha Gupta    | 2024

-- Explanation:
-- Extract year -> sort

-- ==================================================
-- Problem 42: Show days from each order to 30 June 2025.
-- Topic: orders
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT order_id, DATEDIFF('2025-06-30', order_date) AS days_old FROM orders ORDER BY order_id;

-- Expected Output:
-- order_id | days_old
-- ---------+---------
-- 1001     | 169
-- 1002     | 156
-- 1003     | 147
-- 1004     | 132
-- 1005     | 115
-- 1006     | 107
-- 1007     | 89
-- 1008     | 69
-- 1009     | 52
-- 1010     | 31
-- 1011     | 16
-- 1012     | 3

-- Explanation:
-- Subtract dates in days

-- ==================================================
-- Problem 43: Show the expected delivery date, 5 days after ordering.
-- Topic: orders
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT order_id, DATE_ADD(order_date, INTERVAL 5 DAY) AS delivery_date FROM orders ORDER BY order_id;

-- Expected Output:
-- order_id | delivery_date
-- ---------+--------------
-- 1001     | 2025-01-17
-- 1002     | 2025-01-30
-- 1003     | 2025-02-08
-- 1004     | 2025-02-23
-- 1005     | 2025-03-12
-- 1006     | 2025-03-20
-- 1007     | 2025-04-07
-- 1008     | 2025-04-27
-- 1009     | 2025-05-14
-- 1010     | 2025-06-04
-- 1011     | 2025-06-19
-- 1012     | 2025-07-02

-- Explanation:
-- Add an interval

-- ==================================================
-- Problem 44: Replace missing cities with 'Unknown'.
-- Topic: employees
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_name, COALESCE(city,'Unknown') AS city FROM employees ORDER BY employee_id;

-- Expected Output:
-- employee_name | city
-- --------------+----------
-- Anita Rao     | Bengaluru
-- Rahul Sharma  | Bengaluru
-- Kamal Basha   | Anantapur
-- Priya Nair    | Hyderabad
-- Vikram Singh  | Mumbai
-- Sneha Iyer    | Chennai
-- Arjun Reddy   | Hyderabad
-- Meera Das     | Unknown
-- Farhan Ali    | Mumbai
-- Divya Menon   | Bengaluru
-- Suresh Kumar  | Chennai
-- Neha Gupta    | Delhi

-- Explanation:
-- Use the first non-NULL value

-- ==================================================
-- Problem 45: Count all employees.
-- Topic: employees
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT COUNT(*) AS total_employees FROM employees;

-- Expected Output:
-- total_employees
-- ---------------
-- 12

-- Explanation:
-- Count rows

-- ==================================================
-- Problem 46: Find the average product price.
-- Topic: products
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT ROUND(AVG(price),2) AS average_price FROM products;

-- Expected Output:
-- average_price
-- -------------
-- 11316.25

-- Explanation:
-- Average -> round

-- ==================================================
-- Problem 47: Find the highest and lowest marks.
-- Topic: enrollments
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT MAX(marks) AS highest, MIN(marks) AS lowest FROM enrollments;

-- Expected Output:
-- highest | lowest
-- --------+-------
-- 95      | 45

-- Explanation:
-- Aggregate ignores NULL marks

-- ==================================================
-- Problem 48: Count employees per department.
-- Topic: employees
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT department_id, COUNT(*) AS employee_count FROM employees GROUP BY department_id ORDER BY department_id;

-- Expected Output:
-- department_id | employee_count
-- --------------+---------------
-- NULL          | 1
-- 1             | 4
-- 2             | 3
-- 3             | 3
-- 4             | 1

-- Explanation:
-- Group by department -> count each group

-- ==================================================
-- Problem 49: Count customers per city.
-- Topic: customers
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT city, COUNT(*) AS customers_count FROM customers GROUP BY city ORDER BY city;

-- Expected Output:
-- city      | customers_count
-- ----------+----------------
-- Bengaluru | 2
-- Chennai   | 2
-- Delhi     | 1
-- Hyderabad | 1
-- Mumbai    | 1
-- Pune      | 1

-- Explanation:
-- Group by city -> count

-- ==================================================
-- Problem 50: Total stock per category.
-- Topic: products
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT category, SUM(stock) AS total_stock FROM products GROUP BY category ORDER BY category;

-- Expected Output:
-- category    | total_stock
-- ------------+------------
-- Electronics | 360
-- Furniture   | 40
-- Stationery  | 500

-- Explanation:
-- Group by category -> sum stock

-- ==================================================
-- Problem 51: Count orders by status.
-- Topic: orders
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT status, COUNT(*) AS n FROM orders GROUP BY status ORDER BY status;

-- Expected Output:
-- status    | n
-- ----------+--
-- Cancelled | 1
-- Delivered | 9
-- Pending   | 2

-- Explanation:
-- Group by status -> count

-- ==================================================
-- Problem 52: Count enrollments per course.
-- Topic: enrollments
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT course_id, COUNT(*) AS students_count FROM enrollments GROUP BY course_id ORDER BY course_id;

-- Expected Output:
-- course_id | students_count
-- ----------+---------------
-- 1         | 5
-- 2         | 4
-- 3         | 3

-- Explanation:
-- Group by course -> count

-- ==================================================
-- Problem 53: Highest price in each category.
-- Topic: products
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT category, MAX(price) AS highest_price FROM products GROUP BY category ORDER BY category;

-- Expected Output:
-- category    | highest_price
-- ------------+--------------
-- Electronics | 55000.00
-- Furniture   | 12000.00
-- Stationery  | 150.00

-- Explanation:
-- Group -> take maximum

-- ==================================================
-- Problem 54: Total units ordered for each product id.
-- Topic: order_items
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT product_id, SUM(quantity) AS units FROM order_items GROUP BY product_id ORDER BY product_id;

-- Expected Output:
-- product_id | units
-- -----------+------
-- 101        | 4
-- 102        | 15
-- 103        | 9
-- 104        | 7
-- 105        | 3
-- 106        | 150
-- 107        | 30

-- Explanation:
-- Group by product -> sum quantity

-- ==================================================
-- Problem 55: Average age of students by admission year.
-- Topic: students
-- Difficulty: Beginner
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT YEAR(admission_date) AS admission_year, ROUND(AVG(age),2) AS average_age FROM students GROUP BY admission_year ORDER BY admission_year;

-- Expected Output:
-- admission_year | average_age
-- ---------------+------------
-- 2022           | 22.50
-- 2023           | 20.67
-- 2024           | 19.50

-- Explanation:
-- Extract year -> group -> average
