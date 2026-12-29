-- Employee Database Management: analysis queries. Run 01_schema_and_data.sql first.
USE proj_employee;

-- ==================================================
-- Task 01: Employee information
-- Topic: Employee Database Management
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Joins four sources to give one readable profile per employee.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT e.employee_id, e.employee_name, d.department_name, j.job_title, c.amount AS salary FROM employees e JOIN departments d USING(department_id) JOIN jobs j USING(job_id) JOIN current_salaries c USING(employee_id) ORDER BY e.employee_id;

-- Expected Output:
-- employee_id | employee_name | department_name | job_title           | salary
-- ------------+---------------+-----------------+---------------------+-------
-- 101         | Nisha         | Engineering     | Engineering Manager | 165000
-- 102         | Omar          | Engineering     | Software Engineer   | 98000
-- 103         | Pooja         | Engineering     | Software Engineer   | 72000
-- 104         | Qasim         | Analytics       | Data Analyst        | 70000
-- 105         | Ritu          | Analytics       | Data Analyst        | 55000
-- 106         | Sameer        | Sales           | Sales Executive     | 64000
-- 107         | Tanvi         | Sales           | Sales Executive     | 42000
-- 108         | Uday          | Support         | Support Associate   | 35000
-- 109         | Varsha        | Support         | Support Associate   | 32000
-- 110         | Wasim         | Engineering     | Software Engineer   | 68000

-- Explanation:
-- Joins four sources to give one readable profile per employee.

-- ==================================================
-- Task 02: Department-wise employee count
-- Topic: Employee Database Management
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: LEFT JOIN keeps departments even with no staff.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT d.department_name, COUNT(e.employee_id) AS employees_count FROM departments d LEFT JOIN employees e USING(department_id) GROUP BY d.department_id, d.department_name ORDER BY employees_count DESC, d.department_name;

-- Expected Output:
-- department_name | employees_count
-- ----------------+----------------
-- Engineering     | 4
-- Analytics       | 2
-- Sales           | 2
-- Support         | 2

-- Explanation:
-- LEFT JOIN keeps departments even with no staff.

-- ==================================================
-- Task 03: Highest-paid employee
-- Topic: Employee Database Management
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: A subquery finds the maximum and returns all ties.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT e.employee_name, c.amount AS salary FROM employees e JOIN current_salaries c USING(employee_id) WHERE c.amount = (SELECT MAX(amount) FROM current_salaries);

-- Expected Output:
-- employee_name | salary
-- --------------+-------
-- Nisha         | 165000

-- Explanation:
-- A subquery finds the maximum and returns all ties.

-- ==================================================
-- Task 04: Average salary by department
-- Topic: Employee Database Management
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Averages current salaries only, not history.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT d.department_name, ROUND(AVG(c.amount),2) AS average_salary FROM departments d JOIN employees e USING(department_id) JOIN current_salaries c USING(employee_id) GROUP BY d.department_id, d.department_name ORDER BY average_salary DESC;

-- Expected Output:
-- department_name | average_salary
-- ----------------+---------------
-- Engineering     | 100750.00
-- Analytics       | 62500.00
-- Sales           | 53000.00
-- Support         | 33500.00

-- Explanation:
-- Averages current salaries only, not history.

-- ==================================================
-- Task 05: Employees joining in 2023
-- Topic: Employee Database Management
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: A date range keeps the condition index-friendly.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT employee_name, hire_date FROM employees WHERE hire_date >= '2023-01-01' AND hire_date < '2024-01-01' ORDER BY hire_date;

-- Expected Output:
-- employee_name | hire_date
-- --------------+-----------
-- Pooja         | 2023-02-01
-- Ritu          | 2023-07-10
-- Tanvi         | 2023-11-27

-- Explanation:
-- A date range keeps the condition index-friendly.

-- ==================================================
-- Task 06: Salary ranking
-- Topic: Employee Database Management
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: DENSE_RANK gives ties the same rank without gaps.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT e.employee_name, c.amount AS salary, DENSE_RANK() OVER (ORDER BY c.amount DESC) AS salary_rank FROM employees e JOIN current_salaries c USING(employee_id) ORDER BY salary_rank, e.employee_name;

-- Expected Output:
-- employee_name | salary | salary_rank
-- --------------+--------+------------
-- Nisha         | 165000 | 1
-- Omar          | 98000  | 2
-- Pooja         | 72000  | 3
-- Qasim         | 70000  | 4
-- Wasim         | 68000  | 5
-- Sameer        | 64000  | 6
-- Ritu          | 55000  | 7
-- Tanvi         | 42000  | 8
-- Uday          | 35000  | 9
-- Varsha        | 32000  | 10

-- Explanation:
-- DENSE_RANK gives ties the same rank without gaps.

-- ==================================================
-- Task 07: Employees earning above average
-- Topic: Employee Database Management
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Compares each salary with the company average.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT e.employee_name, c.amount AS salary FROM employees e JOIN current_salaries c USING(employee_id) WHERE c.amount > (SELECT AVG(amount) FROM current_salaries) ORDER BY c.amount DESC;

-- Expected Output:
-- employee_name | salary
-- --------------+-------
-- Nisha         | 165000
-- Omar          | 98000
-- Pooja         | 72000

-- Explanation:
-- Compares each salary with the company average.

-- ==================================================
-- Task 08: Latest salary raise per employee
-- Topic: Employee Database Management
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: LAG reads the earlier salary from history.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
WITH h AS (SELECT employee_id, from_date, amount, LAG(amount) OVER (PARTITION BY employee_id ORDER BY from_date) AS previous_amount FROM salaries) SELECT e.employee_name, h.previous_amount, h.amount, ROUND(100*(h.amount-h.previous_amount)/h.previous_amount,2) AS raise_pct FROM h JOIN employees e USING(employee_id) WHERE h.previous_amount IS NOT NULL ORDER BY raise_pct DESC;

-- Expected Output:
-- employee_name | previous_amount | amount | raise_pct
-- --------------+-----------------+--------+----------
-- Sameer        | 48000           | 64000  | 33.33
-- Nisha         | 130000          | 165000 | 26.92
-- Omar          | 80000           | 98000  | 22.50
-- Qasim         | 60000           | 70000  | 16.67

-- Explanation:
-- LAG reads the earlier salary from history.
