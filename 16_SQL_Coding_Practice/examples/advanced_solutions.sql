-- Advanced solutions (MySQL 8.0)
USE sql_journey;

-- ==================================================
-- Problem 106: Use a CTE to list departments whose average salary beats the company average.
-- Topic: employees
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH d AS (SELECT department_id, AVG(salary) AS a FROM employees WHERE department_id IS NOT NULL GROUP BY department_id) SELECT department_id, ROUND(a,2) AS average_salary FROM d WHERE a > (SELECT AVG(salary) FROM employees) ORDER BY department_id;

-- Expected Output:
-- department_id | average_salary
-- --------------+---------------
-- 1             | 92000.00

-- Explanation:
-- Build department averages -> compare with overall average

-- ==================================================
-- Problem 107: Show each customer's share of total revenue.
-- Topic: customers, orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH cr AS (SELECT c.customer_id, c.customer_name, SUM(i.quantity*i.unit_price) AS revenue FROM customers c JOIN orders o USING(customer_id) JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY c.customer_id, c.customer_name) SELECT customer_name, revenue, ROUND(100*revenue/SUM(revenue) OVER(),2) AS share_pct FROM cr ORDER BY revenue DESC, customer_name;

-- Expected Output:
-- customer_name | revenue   | share_pct
-- --------------+-----------+----------
-- Esha Retail   | 117300.00 | 36.76
-- Asha Traders  | 117200.00 | 36.73
-- Bharat Stores | 40100.00  | 12.57
-- Ganesh Rao    | 39000.00  | 12.22
-- Chitra Mart   | 5500.00   | 1.72

-- Explanation:
-- Revenue per customer -> divide by window total

-- ==================================================
-- Problem 108: Find customers above the average customer revenue.
-- Topic: customers, orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH cr AS (SELECT c.customer_id, c.customer_name, SUM(i.quantity*i.unit_price) AS revenue FROM customers c JOIN orders o USING(customer_id) JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY c.customer_id, c.customer_name) SELECT customer_name, revenue FROM cr WHERE revenue > (SELECT AVG(revenue) FROM cr) ORDER BY revenue DESC;

-- Expected Output:
-- customer_name | revenue
-- --------------+----------
-- Esha Retail   | 117300.00
-- Asha Traders  | 117200.00

-- Explanation:
-- Revenue CTE -> compare with its average

-- ==================================================
-- Problem 109: Print the management level of every employee.
-- Topic: employees
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH RECURSIVE t AS (SELECT employee_id, employee_name, 1 AS lvl FROM employees WHERE manager_id IS NULL UNION ALL SELECT e.employee_id, e.employee_name, t.lvl+1 FROM employees e JOIN t ON e.manager_id=t.employee_id) SELECT employee_name, lvl FROM t ORDER BY lvl, employee_id;

-- Expected Output:
-- employee_name | lvl
-- --------------+----
-- Anita Rao     | 1
-- Rahul Sharma  | 2
-- Kamal Basha   | 2
-- Vikram Singh  | 2
-- Meera Das     | 2
-- Neha Gupta    | 2
-- Priya Nair    | 3
-- Sneha Iyer    | 3
-- Arjun Reddy   | 3
-- Farhan Ali    | 3
-- Divya Menon   | 3
-- Suresh Kumar  | 3

-- Explanation:
-- Start at the top -> repeatedly add reports

-- ==================================================
-- Problem 110: Count direct and indirect reports of employee 1.
-- Topic: employees
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH RECURSIVE t AS (SELECT employee_id FROM employees WHERE manager_id=1 UNION ALL SELECT e.employee_id FROM employees e JOIN t ON e.manager_id=t.employee_id) SELECT COUNT(*) AS total_reports FROM t;

-- Expected Output:
-- total_reports
-- -------------
-- 11

-- Explanation:
-- Walk the tree -> count rows

-- ==================================================
-- Problem 111: Generate all months of H1 2025 with delivered revenue.
-- Topic: orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH RECURSIVE cal AS (SELECT 1 AS m UNION ALL SELECT m+1 FROM cal WHERE m<6) SELECT cal.m AS month_no, COALESCE(SUM(i.quantity*i.unit_price),0) AS revenue FROM cal LEFT JOIN orders o ON MONTH(o.order_date)=cal.m AND YEAR(o.order_date)=2025 AND o.status='Delivered' LEFT JOIN order_items i ON i.order_id=o.order_id GROUP BY cal.m ORDER BY cal.m;

-- Expected Output:
-- month_no | revenue
-- ---------+----------
-- 1        | 86200.00
-- 2        | 11500.00
-- 3        | 108000.00
-- 4        | 49100.00
-- 5        | 55000.00
-- 6        | 9300.00

-- Explanation:
-- Build a month list -> left join sales -> fill zeros

-- ==================================================
-- Problem 112: Rank employees by salary.
-- Topic: employees
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_name, salary, DENSE_RANK() OVER(ORDER BY salary DESC) AS salary_rank FROM employees ORDER BY salary_rank, employee_id;

-- Expected Output:
-- employee_name | salary    | salary_rank
-- --------------+-----------+------------
-- Anita Rao     | 120000.00 | 1
-- Vikram Singh  | 90000.00  | 2
-- Rahul Sharma  | 85000.00  | 3
-- Arjun Reddy   | 85000.00  | 3
-- Suresh Kumar  | 78000.00  | 4
-- Divya Menon   | 72000.00  | 5
-- Kamal Basha   | 70000.00  | 6
-- Priya Nair    | 65000.00  | 7
-- Meera Das     | 60000.00  | 8
-- Sneha Iyer    | 55000.00  | 9
-- Farhan Ali    | 55000.00  | 9
-- Neha Gupta    | 50000.00  | 10

-- Explanation:
-- Window ranking over all rows

-- ==================================================
-- Problem 113: Rank employees inside their department.
-- Topic: employees
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT department_id, employee_name, RANK() OVER(PARTITION BY department_id ORDER BY salary DESC) AS dept_rank FROM employees ORDER BY department_id, dept_rank, employee_id;

-- Expected Output:
-- department_id | employee_name | dept_rank
-- --------------+---------------+----------
-- NULL          | Neha Gupta    | 1
-- 1             | Anita Rao     | 1
-- 1             | Rahul Sharma  | 2
-- 1             | Arjun Reddy   | 2
-- 1             | Suresh Kumar  | 4
-- 2             | Divya Menon   | 1
-- 2             | Kamal Basha   | 2
-- 2             | Priya Nair    | 3
-- 3             | Vikram Singh  | 1
-- 3             | Sneha Iyer    | 2
-- 3             | Farhan Ali    | 2
-- 4             | Meera Das     | 1

-- Explanation:
-- Partition by department -> order by salary

-- ==================================================
-- Problem 114: Find the second-highest salary in each department.
-- Topic: employees
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH r AS (SELECT department_id, employee_name, salary, DENSE_RANK() OVER(PARTITION BY department_id ORDER BY salary DESC) AS k FROM employees WHERE department_id IS NOT NULL) SELECT department_id, employee_name, salary FROM r WHERE k=2 ORDER BY department_id, employee_name;

-- Expected Output:
-- department_id | employee_name | salary
-- --------------+---------------+---------
-- 1             | Arjun Reddy   | 85000.00
-- 1             | Rahul Sharma  | 85000.00
-- 2             | Kamal Basha   | 70000.00
-- 3             | Farhan Ali    | 55000.00
-- 3             | Sneha Iyer    | 55000.00

-- Explanation:
-- Dense rank per department -> keep rank 2

-- ==================================================
-- Problem 115: Rank customers by delivered revenue.
-- Topic: customers, orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH cr AS (SELECT c.customer_id, c.customer_name, SUM(i.quantity*i.unit_price) AS revenue FROM customers c JOIN orders o USING(customer_id) JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY c.customer_id, c.customer_name) SELECT RANK() OVER(ORDER BY revenue DESC) AS position, customer_name, revenue FROM cr ORDER BY position, customer_name;

-- Expected Output:
-- position | customer_name | revenue
-- ---------+---------------+----------
-- 1        | Esha Retail   | 117300.00
-- 2        | Asha Traders  | 117200.00
-- 3        | Bharat Stores | 40100.00
-- 4        | Ganesh Rao    | 39000.00
-- 5        | Chitra Mart   | 5500.00

-- Explanation:
-- Aggregate -> then rank

-- ==================================================
-- Problem 116: Rank products by revenue within category.
-- Topic: products, orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH pr AS (SELECT p.category, p.product_name, SUM(i.quantity*i.unit_price) AS revenue FROM products p JOIN order_items i USING(product_id) JOIN orders o USING(order_id) WHERE o.status='Delivered' GROUP BY p.product_id, p.category, p.product_name) SELECT category, product_name, revenue, RANK() OVER(PARTITION BY category ORDER BY revenue DESC) AS k FROM pr ORDER BY category, k;

-- Expected Output:
-- category    | product_name | revenue   | k
-- ------------+--------------+-----------+--
-- Electronics | Laptop       | 218000.00 | 1
-- Electronics | Keyboard     | 10600.00  | 2
-- Electronics | Mouse        | 8500.00   | 3
-- Furniture   | Office Chair | 52500.00  | 1
-- Furniture   | Desk         | 24000.00  | 2
-- Stationery  | Notebook     | 4000.00   | 1
-- Stationery  | Pen Pack     | 1500.00   | 2

-- Explanation:
-- Revenue per product -> rank per category

-- ==================================================
-- Problem 117: Find the top scorer of each course.
-- Topic: students, courses, enrollments
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH r AS (SELECT c.course_name, s.student_name, e.marks, RANK() OVER(PARTITION BY e.course_id ORDER BY e.marks DESC) AS k FROM enrollments e JOIN students s USING(student_id) JOIN courses c USING(course_id) WHERE e.marks IS NOT NULL) SELECT course_name, student_name, marks FROM r WHERE k=1 ORDER BY course_name;

-- Expected Output:
-- course_name        | student_name | marks
-- -------------------+--------------+------
-- Python Programming | Charan       | 91
-- SQL Fundamentals   | Bhavya       | 95
-- Statistics         | Bhavya       | 82

-- Explanation:
-- Rank marks per course -> keep first

-- ==================================================
-- Problem 118: Show the two newest orders of each customer.
-- Topic: orders
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH r AS (SELECT customer_id, order_id, order_date, ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_date DESC, order_id DESC) AS rn FROM orders) SELECT customer_id, order_id, order_date FROM r WHERE rn<=2 ORDER BY customer_id, rn;

-- Expected Output:
-- customer_id | order_id | order_date
-- ------------+----------+-----------
-- 1           | 1009     | 2025-05-09
-- 1           | 1004     | 2025-02-18
-- 2           | 1007     | 2025-04-02
-- 2           | 1002     | 2025-01-25
-- 3           | 1012     | 2025-06-27
-- 3           | 1003     | 2025-02-03
-- 4           | 1005     | 2025-03-07
-- 5           | 1011     | 2025-06-14
-- 5           | 1006     | 2025-03-15
-- 6           | 1008     | 2025-04-22
-- 7           | 1010     | 2025-05-30

-- Explanation:
-- Number orders newest first -> keep two

-- ==================================================
-- Problem 119: Rank students by total marks.
-- Topic: students, enrollments
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT s.student_name, SUM(e.marks) AS total_marks, DENSE_RANK() OVER(ORDER BY SUM(e.marks) DESC) AS k FROM students s JOIN enrollments e USING(student_id) GROUP BY s.student_id, s.student_name ORDER BY k, s.student_name;

-- Expected Output:
-- student_name | total_marks | k
-- -------------+-------------+--
-- Charan       | 232         | 1
-- Bhavya       | 177         | 2
-- Deepika      | 173         | 3
-- Aarav        | 164         | 4
-- Fathima      | 72          | 5
-- Eshan        | 45          | 6

-- Explanation:
-- Sum marks -> rank totals

-- ==================================================
-- Problem 120: Show running delivered revenue by month.
-- Topic: orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH m AS (SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS mth, SUM(i.quantity*i.unit_price) AS revenue FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY mth) SELECT mth, revenue, SUM(revenue) OVER(ORDER BY mth) AS running_total FROM m ORDER BY mth;

-- Expected Output:
-- mth     | revenue   | running_total
-- --------+-----------+--------------
-- 2025-01 | 86200.00  | 86200.00
-- 2025-02 | 11500.00  | 97700.00
-- 2025-03 | 108000.00 | 205700.00
-- 2025-04 | 49100.00  | 254800.00
-- 2025-05 | 55000.00  | 309800.00
-- 2025-06 | 9300.00   | 319100.00

-- Explanation:
-- Monthly totals -> cumulative window

-- ==================================================
-- Problem 121: Show running payroll by hire date.
-- Topic: employees
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_name, hire_date, SUM(salary) OVER(ORDER BY hire_date, employee_id) AS running_payroll FROM employees ORDER BY hire_date, employee_id;

-- Expected Output:
-- employee_name | hire_date  | running_payroll
-- --------------+------------+----------------
-- Anita Rao     | 2019-03-15 | 120000.00
-- Vikram Singh  | 2020-05-25 | 210000.00
-- Rahul Sharma  | 2021-07-01 | 295000.00
-- Meera Das     | 2021-09-30 | 355000.00
-- Arjun Reddy   | 2022-02-14 | 440000.00
-- Priya Nair    | 2022-11-20 | 505000.00
-- Kamal Basha   | 2023-01-10 | 575000.00
-- Sneha Iyer    | 2023-06-05 | 630000.00
-- Suresh Kumar  | 2023-08-21 | 708000.00
-- Farhan Ali    | 2024-01-08 | 763000.00
-- Divya Menon   | 2024-03-18 | 835000.00
-- Neha Gupta    | 2024-07-01 | 885000.00

-- Explanation:
-- Order by hire date -> accumulate

-- ==================================================
-- Problem 122: Show running order count per customer.
-- Topic: orders
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT customer_id, order_date, COUNT(*) OVER(PARTITION BY customer_id ORDER BY order_date, order_id) AS order_number FROM orders ORDER BY customer_id, order_date;

-- Expected Output:
-- customer_id | order_date | order_number
-- ------------+------------+-------------
-- 1           | 2025-01-12 | 1
-- 1           | 2025-02-18 | 2
-- 1           | 2025-05-09 | 3
-- 2           | 2025-01-25 | 1
-- 2           | 2025-04-02 | 2
-- 3           | 2025-02-03 | 1
-- 3           | 2025-06-27 | 2
-- 4           | 2025-03-07 | 1
-- 5           | 2025-03-15 | 1
-- 5           | 2025-06-14 | 2
-- 6           | 2025-04-22 | 1
-- 7           | 2025-05-30 | 1

-- Explanation:
-- Partition by customer -> cumulative count

-- ==================================================
-- Problem 123: Show cumulative units sold per product over time.
-- Topic: orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT i.product_id, o.order_date, SUM(i.quantity) OVER(PARTITION BY i.product_id ORDER BY o.order_date, o.order_id) AS cumulative_units FROM order_items i JOIN orders o USING(order_id) ORDER BY i.product_id, o.order_date;

-- Expected Output:
-- product_id | order_date | cumulative_units
-- -----------+------------+-----------------
-- 101        | 2025-01-12 | 1
-- 101        | 2025-03-15 | 3
-- 101        | 2025-05-09 | 4
-- 102        | 2025-01-12 | 2
-- 102        | 2025-04-02 | 12
-- 102        | 2025-06-14 | 15
-- 103        | 2025-02-18 | 5
-- 103        | 2025-04-02 | 9
-- 104        | 2025-01-25 | 4
-- 104        | 2025-04-22 | 6
-- 104        | 2025-06-14 | 7
-- 105        | 2025-03-07 | 1
-- 105        | 2025-04-22 | 3
-- 106        | 2025-02-03 | 50
-- 106        | 2025-05-30 | 150
-- 107        | 2025-02-03 | 10
-- 107        | 2025-06-27 | 30

-- Explanation:
-- Partition by product -> accumulate quantity

-- ==================================================
-- Problem 124: Calculate month-over-month revenue growth.
-- Topic: orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH m AS (SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS mth, SUM(i.quantity*i.unit_price) AS revenue FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY mth) SELECT mth, revenue, ROUND(100*(revenue-LAG(revenue) OVER(ORDER BY mth))/NULLIF(LAG(revenue) OVER(ORDER BY mth),0),2) AS growth_pct FROM m ORDER BY mth;

-- Expected Output:
-- mth     | revenue   | growth_pct
-- --------+-----------+-----------
-- 2025-01 | 86200.00  | NULL
-- 2025-02 | 11500.00  | -86.66
-- 2025-03 | 108000.00 | 839.13
-- 2025-04 | 49100.00  | -54.54
-- 2025-05 | 55000.00  | 12.02
-- 2025-06 | 9300.00   | -83.09

-- Explanation:
-- Monthly totals -> previous month with LAG -> percentage

-- ==================================================
-- Problem 125: Calculate a 3-month moving average of revenue.
-- Topic: orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH m AS (SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS mth, SUM(i.quantity*i.unit_price) AS revenue FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY mth) SELECT mth, ROUND(AVG(revenue) OVER(ORDER BY mth ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2) AS moving_average FROM m ORDER BY mth;

-- Expected Output:
-- mth     | moving_average
-- --------+---------------
-- 2025-01 | 86200.00
-- 2025-02 | 48850.00
-- 2025-03 | 68566.67
-- 2025-04 | 56200.00
-- 2025-05 | 70700.00
-- 2025-06 | 37800.00

-- Explanation:
-- Monthly totals -> frame of three rows

-- ==================================================
-- Problem 126: Show days since each customer's previous order.
-- Topic: orders
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT customer_id, order_date, DATEDIFF(order_date, LAG(order_date) OVER(PARTITION BY customer_id ORDER BY order_date)) AS days_since_previous FROM orders ORDER BY customer_id, order_date;

-- Expected Output:
-- customer_id | order_date | days_since_previous
-- ------------+------------+--------------------
-- 1           | 2025-01-12 | NULL
-- 1           | 2025-02-18 | 37
-- 1           | 2025-05-09 | 80
-- 2           | 2025-01-25 | NULL
-- 2           | 2025-04-02 | 67
-- 3           | 2025-02-03 | NULL
-- 3           | 2025-06-27 | 144
-- 4           | 2025-03-07 | NULL
-- 5           | 2025-03-15 | NULL
-- 5           | 2025-06-14 | 91
-- 6           | 2025-04-22 | NULL
-- 7           | 2025-05-30 | NULL

-- Explanation:
-- LAG inside customer -> date difference

-- ==================================================
-- Problem 127: Find employees earning above their department average.
-- Topic: employees
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_name, department_id, salary FROM employees e WHERE salary > (SELECT AVG(salary) FROM employees x WHERE x.department_id=e.department_id) ORDER BY department_id, employee_id;

-- Expected Output:
-- employee_name | department_id | salary
-- --------------+---------------+----------
-- Anita Rao     | 1             | 120000.00
-- Kamal Basha   | 2             | 70000.00
-- Divya Menon   | 2             | 72000.00
-- Vikram Singh  | 3             | 90000.00

-- Explanation:
-- For each row compute its department average

-- Alternative:
-- WITH a AS (SELECT employee_name, employee_id, department_id, salary, AVG(salary) OVER(PARTITION BY department_id) AS av FROM employees WHERE department_id IS NOT NULL) SELECT employee_name, department_id, salary FROM a WHERE salary>av ORDER BY department_id, employee_id;

-- ==================================================
-- Problem 128: Find the highest earner of each department.
-- Topic: employees
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_name, department_id, salary FROM employees e WHERE salary = (SELECT MAX(salary) FROM employees x WHERE x.department_id=e.department_id) ORDER BY department_id;

-- Expected Output:
-- employee_name | department_id | salary
-- --------------+---------------+----------
-- Anita Rao     | 1             | 120000.00
-- Divya Menon   | 2             | 72000.00
-- Vikram Singh  | 3             | 90000.00
-- Meera Das     | 4             | 60000.00

-- Explanation:
-- Correlated maximum per department

-- ==================================================
-- Problem 129: Find customers whose latest order is delivered.
-- Topic: customers, orders
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT c.customer_name FROM customers c JOIN orders o USING(customer_id) WHERE o.order_date=(SELECT MAX(x.order_date) FROM orders x WHERE x.customer_id=c.customer_id) AND o.status='Delivered' ORDER BY c.customer_id;

-- Expected Output:
-- customer_name
-- -------------
-- Asha Traders
-- Bharat Stores
-- Esha Retail
-- Ganesh Rao

-- Explanation:
-- Find each latest order -> test status

-- ==================================================
-- Problem 130: Find products priced above their category average.
-- Topic: products
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT product_name, category, price FROM products p WHERE price>(SELECT AVG(price) FROM products q WHERE q.category=p.category) ORDER BY category, price;

-- Expected Output:
-- product_name | category    | price
-- -------------+-------------+---------
-- Laptop       | Electronics | 55000.00
-- Desk         | Furniture   | 12000.00
-- Pen Pack     | Stationery  | 150.00

-- Explanation:
-- Correlate on category

-- ==================================================
-- Problem 131: Find students who beat the course average.
-- Topic: enrollments
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT e.course_id, e.student_id, e.marks FROM enrollments e WHERE e.marks>(SELECT AVG(x.marks) FROM enrollments x WHERE x.course_id=e.course_id) ORDER BY e.course_id, e.student_id;

-- Expected Output:
-- course_id | student_id | marks
-- ----------+------------+------
-- 1         | 1          | 88
-- 1         | 2          | 95
-- 1         | 4          | 88
-- 2         | 3          | 91
-- 2         | 4          | 85
-- 3         | 2          | 82
-- 3         | 3          | 74

-- Explanation:
-- Average per course -> compare

-- ==================================================
-- Problem 132: Find students enrolled in both course 1 and course 2.
-- Topic: students, enrollments
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT s.student_name FROM students s WHERE EXISTS (SELECT 1 FROM enrollments e WHERE e.student_id=s.student_id AND e.course_id=1) AND EXISTS (SELECT 1 FROM enrollments e WHERE e.student_id=s.student_id AND e.course_id=2) ORDER BY s.student_id;

-- Expected Output:
-- student_name
-- ------------
-- Aarav
-- Charan
-- Deepika

-- Explanation:
-- Two existence tests

-- Alternative:
-- SELECT s.student_name FROM students s JOIN enrollments e USING(student_id) WHERE e.course_id IN (1,2) GROUP BY s.student_id, s.student_name HAVING COUNT(*)=2 ORDER BY s.student_id;

-- ==================================================
-- Problem 133: Find customers who bought every category that customer 1 bought.
-- Topic: products, orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH b AS (SELECT DISTINCT o.customer_id, p.category FROM orders o JOIN order_items i USING(order_id) JOIN products p USING(product_id)) SELECT customer_id FROM b WHERE category IN (SELECT category FROM b WHERE customer_id=1) AND customer_id<>1 GROUP BY customer_id HAVING COUNT(*)=(SELECT COUNT(*) FROM b WHERE customer_id=1) ORDER BY customer_id;

-- Expected Output:
-- customer_id
-- -----------
-- 2
-- 5

-- Explanation:
-- List categories per customer -> count matches with customer 1

-- ==================================================
-- Problem 134: Show full order details across four tables.
-- Topic: customers, products, orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT o.order_id, c.customer_name, p.product_name, i.quantity*i.unit_price AS amount FROM orders o JOIN customers c USING(customer_id) JOIN order_items i USING(order_id) JOIN products p USING(product_id) ORDER BY o.order_id, p.product_name;

-- Expected Output:
-- order_id | customer_name | product_name | amount
-- ---------+---------------+--------------+----------
-- 1001     | Asha Traders  | Laptop       | 55000.00
-- 1001     | Asha Traders  | Mouse        | 1200.00
-- 1002     | Bharat Stores | Office Chair | 30000.00
-- 1003     | Chitra Mart   | Notebook     | 4000.00
-- 1003     | Chitra Mart   | Pen Pack     | 1500.00
-- 1004     | Asha Traders  | Keyboard     | 6000.00
-- 1005     | Deepak Jain   | Desk         | 12000.00
-- 1006     | Esha Retail   | Laptop       | 108000.00
-- 1007     | Bharat Stores | Keyboard     | 4600.00
-- 1007     | Bharat Stores | Mouse        | 5500.00
-- 1008     | Ganesh Rao    | Desk         | 24000.00
-- 1008     | Ganesh Rao    | Office Chair | 15000.00
-- 1009     | Asha Traders  | Laptop       | 55000.00
-- 1010     | Harini S      | Notebook     | 7500.00
-- 1011     | Esha Retail   | Mouse        | 1800.00
-- 1011     | Esha Retail   | Office Chair | 7500.00
-- 1012     | Chitra Mart   | Pen Pack     | 2800.00

-- Explanation:
-- Chain three joins -> compute line amount

-- ==================================================
-- Problem 135: Find pairs of products bought together.
-- Topic: order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT a.product_id AS product_a, b.product_id AS product_b, COUNT(*) AS times FROM order_items a JOIN order_items b ON a.order_id=b.order_id AND a.product_id<b.product_id GROUP BY a.product_id, b.product_id ORDER BY times DESC, product_a, product_b;

-- Expected Output:
-- product_a | product_b | times
-- ----------+-----------+------
-- 101       | 102       | 1
-- 102       | 103       | 1
-- 102       | 104       | 1
-- 104       | 105       | 1
-- 106       | 107       | 1

-- Explanation:
-- Self join items by order -> count pairs

-- ==================================================
-- Problem 136: Show every department with its top earner, even if empty.
-- Topic: departments, employees
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH r AS (SELECT department_id, employee_name, salary, ROW_NUMBER() OVER(PARTITION BY department_id ORDER BY salary DESC, employee_id) AS rn FROM employees) SELECT d.department_name, r.employee_name, r.salary FROM departments d LEFT JOIN r ON r.department_id=d.department_id AND r.rn=1 ORDER BY d.department_id;

-- Expected Output:
-- department_name | employee_name | salary
-- ----------------+---------------+----------
-- Engineering     | Anita Rao     | 120000.00
-- Data Analytics  | Divya Menon   | 72000.00
-- Sales           | Vikram Singh  | 90000.00
-- Human Resources | Meera Das     | 60000.00
-- Legal           | NULL          | NULL

-- Explanation:
-- Rank per department -> left join rank 1

-- ==================================================
-- Problem 137: Make a student by course matrix of marks.
-- Topic: students, enrollments
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT s.student_name, MAX(CASE WHEN e.course_id=1 THEN e.marks END) AS sql_marks, MAX(CASE WHEN e.course_id=2 THEN e.marks END) AS python_marks, MAX(CASE WHEN e.course_id=3 THEN e.marks END) AS statistics_marks FROM students s LEFT JOIN enrollments e USING(student_id) GROUP BY s.student_id, s.student_name ORDER BY s.student_id;

-- Expected Output:
-- student_name | sql_marks | python_marks | statistics_marks
-- -------------+-----------+--------------+-----------------
-- Aarav        | 88        | 76           | NULL
-- Bhavya       | 95        | NULL         | 82
-- Charan       | 67        | 91           | 74
-- Deepika      | 88        | 85           | NULL
-- Eshan        | NULL      | NULL         | 45
-- Fathima      | 72        | NULL         | NULL
-- Gokul        | NULL      | NULL         | NULL

-- Explanation:
-- Join -> group by student -> one CASE per course

-- ==================================================
-- Problem 138: Reconcile departments and employees from both sides.
-- Topic: departments, employees
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT d.department_name, e.employee_name FROM departments d LEFT JOIN employees e USING(department_id) WHERE e.employee_id IS NULL UNION ALL SELECT NULL, e.employee_name FROM employees e WHERE e.department_id IS NULL ORDER BY department_name, employee_name;

-- Expected Output:
-- department_name | employee_name
-- ----------------+--------------
-- NULL            | Neha Gupta
-- Legal           | NULL

-- Explanation:
-- Find empty departments -> add unassigned employees

-- ==================================================
-- Problem 139: Business: find repeat customers.
-- Topic: customers, orders
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT c.customer_name, COUNT(*) AS delivered_orders FROM customers c JOIN orders o USING(customer_id) WHERE o.status='Delivered' GROUP BY c.customer_id, c.customer_name HAVING COUNT(*)>1 ORDER BY delivered_orders DESC, c.customer_name;

-- Expected Output:
-- customer_name | delivered_orders
-- --------------+-----------------
-- Asha Traders  | 3
-- Bharat Stores | 2
-- Esha Retail   | 2

-- Explanation:
-- Count delivered orders -> keep more than one

-- ==================================================
-- Problem 140: Business: find customers inactive since April 2025.
-- Topic: customers, orders
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT c.customer_name, MAX(o.order_date) AS last_order FROM customers c LEFT JOIN orders o USING(customer_id) GROUP BY c.customer_id, c.customer_name HAVING last_order IS NULL OR last_order < '2025-04-01' ORDER BY c.customer_id;

-- Expected Output:
-- customer_name | last_order
-- --------------+-----------
-- Deepak Jain   | 2025-03-07
-- Imran Khan    | NULL

-- Explanation:
-- Latest order per customer -> keep old or missing

-- ==================================================
-- Problem 141: Business: revenue lost to cancelled orders.
-- Topic: orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT COALESCE(SUM(i.quantity*i.unit_price),0) AS lost_revenue FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Cancelled';

-- Expected Output:
-- lost_revenue
-- ------------
-- 12000.00

-- Explanation:
-- Filter cancelled -> sum

-- ==================================================
-- Problem 142: Business: average order value per month.
-- Topic: orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH t AS (SELECT o.order_id, DATE_FORMAT(o.order_date,'%Y-%m') AS mth, SUM(i.quantity*i.unit_price) AS total FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY o.order_id, mth) SELECT mth, ROUND(AVG(total),2) AS average_order_value FROM t GROUP BY mth ORDER BY mth;

-- Expected Output:
-- mth     | average_order_value
-- --------+--------------------
-- 2025-01 | 43100.00
-- 2025-02 | 5750.00
-- 2025-03 | 108000.00
-- 2025-04 | 24550.00
-- 2025-05 | 55000.00
-- 2025-06 | 9300.00

-- Explanation:
-- Total each order -> average by month

-- ==================================================
-- Problem 143: Business: categories contributing at least 10 percent of revenue.
-- Topic: products, orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH c AS (SELECT p.category, SUM(i.quantity*i.unit_price) AS revenue FROM products p JOIN order_items i USING(product_id) JOIN orders o USING(order_id) WHERE o.status='Delivered' GROUP BY p.category), s AS (SELECT category, ROUND(100*revenue/SUM(revenue) OVER(),2) AS pct FROM c) SELECT category, pct FROM s WHERE pct>=10 ORDER BY pct DESC;

-- Expected Output:
-- category    | pct
-- ------------+------
-- Electronics | 74.30
-- Furniture   | 23.97

-- Explanation:
-- Revenue by category -> window share -> filter

-- ==================================================
-- Problem 144: Business: products that need restocking.
-- Topic: products, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT p.product_name, p.stock, COALESCE(SUM(i.quantity),0) AS units_ordered FROM products p LEFT JOIN order_items i USING(product_id) GROUP BY p.product_id, p.product_name, p.stock HAVING p.stock < units_ordered ORDER BY p.product_name;

-- Expected Output:
-- product_name | stock | units_ordered
-- -------------+-------+--------------
-- Pen Pack     | 0     | 30

-- Explanation:
-- Sum demand -> compare with stock

-- ==================================================
-- Problem 145: Business: split customers into revenue tiers.
-- Topic: customers, orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH cr AS (SELECT c.customer_id, c.customer_name, SUM(i.quantity*i.unit_price) AS revenue FROM customers c JOIN orders o USING(customer_id) JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY c.customer_id, c.customer_name) SELECT customer_name, revenue, NTILE(3) OVER(ORDER BY revenue DESC) AS tier FROM cr ORDER BY tier, revenue DESC;

-- Expected Output:
-- customer_name | revenue   | tier
-- --------------+-----------+-----
-- Esha Retail   | 117300.00 | 1
-- Asha Traders  | 117200.00 | 1
-- Bharat Stores | 40100.00  | 2
-- Ganesh Rao    | 39000.00  | 2
-- Chitra Mart   | 5500.00   | 3

-- Explanation:
-- Revenue per customer -> three buckets

-- ==================================================
-- Problem 146: Optimise: filter a month without applying a function to the column.
-- Topic: orders
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT order_id, order_date FROM orders WHERE order_date>='2025-02-01' AND order_date<'2025-03-01' ORDER BY order_id;

-- Expected Output:
-- order_id | order_date
-- ---------+-----------
-- 1003     | 2025-02-03
-- 1004     | 2025-02-18

-- Explanation:
-- Use a range so an index on the date can be used

-- Alternative:
-- SELECT order_id, order_date FROM orders WHERE MONTH(order_date)=2 AND YEAR(order_date)=2025 ORDER BY order_id;

-- ==================================================
-- Problem 147: Optimise: replace COUNT with EXISTS to test for orders.
-- Topic: customers, orders
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT c.customer_name FROM customers c WHERE EXISTS (SELECT 1 FROM orders o WHERE o.customer_id=c.customer_id) ORDER BY c.customer_id;

-- Expected Output:
-- customer_name
-- -------------
-- Asha Traders
-- Bharat Stores
-- Chitra Mart
-- Deepak Jain
-- Esha Retail
-- Ganesh Rao
-- Harini S

-- Explanation:
-- EXISTS can stop at the first match

-- Alternative:
-- SELECT c.customer_name FROM customers c WHERE (SELECT COUNT(*) FROM orders o WHERE o.customer_id=c.customer_id)>0 ORDER BY c.customer_id;

-- ==================================================
-- Problem 148: Optimise: keyset pagination for the next 3 orders after id 1005.
-- Topic: orders
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT order_id, order_date FROM orders WHERE order_id>1005 ORDER BY order_id LIMIT 3;

-- Expected Output:
-- order_id | order_date
-- ---------+-----------
-- 1006     | 2025-03-15
-- 1007     | 2025-04-02
-- 1008     | 2025-04-22

-- Explanation:
-- Seek by key instead of OFFSET

-- Alternative:
-- SELECT order_id, order_date FROM orders ORDER BY order_id LIMIT 3 OFFSET 5;

-- ==================================================
-- Problem 149: Optimise: aggregate before joining.
-- Topic: orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH t AS (SELECT order_id, SUM(quantity*unit_price) AS total FROM order_items GROUP BY order_id) SELECT o.order_id, o.status, t.total FROM orders o JOIN t USING(order_id) ORDER BY o.order_id;

-- Expected Output:
-- order_id | status    | total
-- ---------+-----------+----------
-- 1001     | Delivered | 56200.00
-- 1002     | Delivered | 30000.00
-- 1003     | Delivered | 5500.00
-- 1004     | Delivered | 6000.00
-- 1005     | Cancelled | 12000.00
-- 1006     | Delivered | 108000.00
-- 1007     | Delivered | 10100.00
-- 1008     | Delivered | 39000.00
-- 1009     | Delivered | 55000.00
-- 1010     | Pending   | 7500.00
-- 1011     | Delivered | 9300.00
-- 1012     | Pending   | 2800.00

-- Explanation:
-- Reduce item rows first -> then join one-to-one

-- ==================================================
-- Problem 150: Optimise: use one pass for several counts.
-- Topic: employees
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT COUNT(*) AS all_employees, SUM(salary>=80000) AS high_earners, SUM(city='Bengaluru') AS in_bengaluru FROM employees;

-- Expected Output:
-- all_employees | high_earners | in_bengaluru
-- --------------+--------------+-------------
-- 12            | 4            | 3

-- Explanation:
-- Conditional aggregates avoid three separate queries

-- ==================================================
-- Problem 151: Optimise: inspect the plan of a join.
-- Topic: customers, orders
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
EXPLAIN FORMAT=TREE SELECT o.order_id FROM orders o JOIN customers c USING(customer_id) WHERE c.customer_id=1;

-- Expected Output:
-- EXPLAIN
-- ------------------------------------------------------------------------------------
-- -> Covering index lookup on o using customer_id (customer_id=1)  (cost=0.55 rows=3)

-- Explanation:
-- Run EXPLAIN -> read the access method of each table

-- ==================================================
-- Problem 152: Show each employee's salary difference from the next higher paid colleague.
-- Topic: employees
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT employee_name, salary, LAG(salary) OVER(ORDER BY salary DESC, employee_id) - salary AS gap FROM employees ORDER BY salary DESC, employee_id;

-- Expected Output:
-- employee_name | salary    | gap
-- --------------+-----------+---------
-- Anita Rao     | 120000.00 | NULL
-- Vikram Singh  | 90000.00  | 30000.00
-- Rahul Sharma  | 85000.00  | 5000.00
-- Arjun Reddy   | 85000.00  | 0.00
-- Suresh Kumar  | 78000.00  | 7000.00
-- Divya Menon   | 72000.00  | 6000.00
-- Kamal Basha   | 70000.00  | 2000.00
-- Priya Nair    | 65000.00  | 5000.00
-- Meera Das     | 60000.00  | 5000.00
-- Sneha Iyer    | 55000.00  | 5000.00
-- Farhan Ali    | 55000.00  | 0.00
-- Neha Gupta    | 50000.00  | 5000.00

-- Explanation:
-- Sort by salary -> read the previous row -> subtract

-- ==================================================
-- Problem 153: Show the first purchase date of each customer beside every order.
-- Topic: orders
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT customer_id, order_id, order_date, FIRST_VALUE(order_date) OVER(PARTITION BY customer_id ORDER BY order_date) AS first_purchase FROM orders ORDER BY customer_id, order_date;

-- Expected Output:
-- customer_id | order_id | order_date | first_purchase
-- ------------+----------+------------+---------------
-- 1           | 1001     | 2025-01-12 | 2025-01-12
-- 1           | 1004     | 2025-02-18 | 2025-01-12
-- 1           | 1009     | 2025-05-09 | 2025-01-12
-- 2           | 1002     | 2025-01-25 | 2025-01-25
-- 2           | 1007     | 2025-04-02 | 2025-01-25
-- 3           | 1003     | 2025-02-03 | 2025-02-03
-- 3           | 1012     | 2025-06-27 | 2025-02-03
-- 4           | 1005     | 2025-03-07 | 2025-03-07
-- 5           | 1006     | 2025-03-15 | 2025-03-15
-- 5           | 1011     | 2025-06-14 | 2025-03-15
-- 6           | 1008     | 2025-04-22 | 2025-04-22
-- 7           | 1010     | 2025-05-30 | 2025-05-30

-- Explanation:
-- Partition by customer -> take the first date

-- ==================================================
-- Problem 154: Find months whose revenue fell compared with the previous month.
-- Topic: orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH m AS (SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS mth, SUM(i.quantity*i.unit_price) AS revenue FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY mth), c AS (SELECT mth, revenue, LAG(revenue) OVER(ORDER BY mth) AS previous_revenue FROM m) SELECT * FROM c WHERE revenue<previous_revenue ORDER BY mth;

-- Expected Output:
-- mth     | revenue  | previous_revenue
-- --------+----------+-----------------
-- 2025-02 | 11500.00 | 86200.00
-- 2025-04 | 49100.00 | 108000.00
-- 2025-06 | 9300.00  | 55000.00

-- Explanation:
-- Monthly revenue -> previous value -> keep drops

-- ==================================================
-- Problem 155: Find the top 3 customers and their share of revenue.
-- Topic: orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH cr AS (SELECT o.customer_id, SUM(i.quantity*i.unit_price) AS revenue FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY o.customer_id) SELECT customer_id, revenue, ROUND(100*revenue/SUM(revenue) OVER(),2) AS pct FROM cr ORDER BY revenue DESC LIMIT 3;

-- Expected Output:
-- customer_id | revenue   | pct
-- ------------+-----------+------
-- 5           | 117300.00 | 36.76
-- 1           | 117200.00 | 36.73
-- 2           | 40100.00  | 12.57

-- Explanation:
-- Revenue per customer -> window share -> top three

-- ==================================================
-- Problem 156: Split employees into salary quartiles and count each.
-- Topic: employees
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH q AS (SELECT NTILE(4) OVER(ORDER BY salary, employee_id) AS quartile, salary FROM employees) SELECT quartile, COUNT(*) AS n, MIN(salary) AS low, MAX(salary) AS high FROM q GROUP BY quartile ORDER BY quartile;

-- Expected Output:
-- quartile | n | low      | high
-- ---------+---+----------+----------
-- 1        | 3 | 50000.00 | 55000.00
-- 2        | 3 | 60000.00 | 70000.00
-- 3        | 3 | 72000.00 | 85000.00
-- 4        | 3 | 85000.00 | 120000.00

-- Explanation:
-- Assign quartiles -> summarise each

-- ==================================================
-- Problem 157: Show each department's payroll as a percentage of the total.
-- Topic: employees
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT department_id, SUM(salary) AS payroll, ROUND(100*SUM(salary)/SUM(SUM(salary)) OVER(),2) AS pct FROM employees GROUP BY department_id ORDER BY department_id;

-- Expected Output:
-- department_id | payroll   | pct
-- --------------+-----------+------
-- NULL          | 50000.00  | 5.65
-- 1             | 368000.00 | 41.58
-- 2             | 207000.00 | 23.39
-- 3             | 200000.00 | 22.60
-- 4             | 60000.00  | 6.78

-- Explanation:
-- Group payroll -> window over the group totals

-- ==================================================
-- Problem 158: Find the longest-serving employee of each city.
-- Topic: employees
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
WITH r AS (SELECT city, employee_name, hire_date, ROW_NUMBER() OVER(PARTITION BY city ORDER BY hire_date, employee_id) AS rn FROM employees WHERE city IS NOT NULL) SELECT city, employee_name, hire_date FROM r WHERE rn=1 ORDER BY city;

-- Expected Output:
-- city      | employee_name | hire_date
-- ----------+---------------+-----------
-- Anantapur | Kamal Basha   | 2023-01-10
-- Bengaluru | Anita Rao     | 2019-03-15
-- Chennai   | Sneha Iyer    | 2023-06-05
-- Delhi     | Neha Gupta    | 2024-07-01
-- Hyderabad | Arjun Reddy   | 2022-02-14
-- Mumbai    | Vikram Singh  | 2020-05-25

-- Explanation:
-- Number by hire date within city -> keep first

-- ==================================================
-- Problem 159: Find products ordered by more than one customer.
-- Topic: products, orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT p.product_name, COUNT(DISTINCT o.customer_id) AS buyers FROM products p JOIN order_items i USING(product_id) JOIN orders o USING(order_id) GROUP BY p.product_id, p.product_name HAVING COUNT(DISTINCT o.customer_id)>1 ORDER BY buyers DESC, p.product_name;

-- Expected Output:
-- product_name | buyers
-- -------------+-------
-- Mouse        | 3
-- Office Chair | 3
-- Desk         | 2
-- Keyboard     | 2
-- Laptop       | 2
-- Notebook     | 2

-- Explanation:
-- Count distinct buyers -> filter

-- ==================================================
-- Problem 160: Show the delivered revenue and order count for each customer including zeros.
-- Topic: customers, orders, order_items
-- Difficulty: Advanced
-- ==================================================
-- Purpose: practise this query pattern.
-- Syntax: SELECT ... FROM ... [WHERE] [GROUP BY] [HAVING] [ORDER BY] [LIMIT];

-- Query:
SELECT c.customer_name, COUNT(DISTINCT o.order_id) AS delivered_orders, COALESCE(SUM(i.quantity*i.unit_price),0) AS revenue FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id AND o.status='Delivered' LEFT JOIN order_items i ON i.order_id=o.order_id GROUP BY c.customer_id, c.customer_name ORDER BY revenue DESC, c.customer_name;

-- Expected Output:
-- customer_name | delivered_orders | revenue
-- --------------+------------------+----------
-- Esha Retail   | 2                | 117300.00
-- Asha Traders  | 3                | 117200.00
-- Bharat Stores | 2                | 40100.00
-- Ganesh Rao    | 1                | 39000.00
-- Chitra Mart   | 1                | 5500.00
-- Deepak Jain   | 0                | 0.00
-- Harini S      | 0                | 0.00
-- Imran Khan    | 0                | 0.00

-- Explanation:
-- Keep the status test in ON -> count and sum -> zero-fill
