-- Multiple CTEs, CTE with JOIN, GROUP BY and Subqueries  (11_CTE)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 04: CTE with GROUP BY and JOIN
-- Topic: Multiple CTEs, CTE with JOIN, GROUP BY and Subqueries
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- Build an answer as a pipeline.

-- Syntax:
-- WITH a AS (...), b AS (SELECT ... FROM a) SELECT ... FROM b;

-- Query:
WITH dept_stats AS (SELECT department_id, COUNT(*) AS staff, ROUND(AVG(salary),2) AS avg_salary FROM employees GROUP BY department_id)
SELECT d.department_name, s.staff, s.avg_salary FROM dept_stats s JOIN departments d USING(department_id) ORDER BY s.avg_salary DESC;

-- Expected Output:
-- department_name | staff | avg_salary
-- ----------------+-------+-----------
-- Engineering     | 4     | 92000.00
-- Data Analytics  | 3     | 69000.00
-- Sales           | 3     | 66666.67
-- Human Resources | 1     | 60000.00
--

-- Explanation:
-- Aggregate first, join second.

-- ==================================================
-- Program 05: Multiple CTEs
-- Topic: Multiple CTEs, CTE with JOIN, GROUP BY and Subqueries
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- Build an answer as a pipeline.

-- Syntax:
-- WITH a AS (...), b AS (SELECT ... FROM a) SELECT ... FROM b;

-- Query:
WITH totals AS (SELECT o.customer_id, SUM(i.quantity*i.unit_price) AS spend FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY o.customer_id),
average AS (SELECT AVG(spend) AS avg_spend FROM totals)
SELECT c.customer_name, t.spend FROM totals t JOIN average a ON t.spend > a.avg_spend JOIN customers c USING(customer_id) ORDER BY t.spend DESC;

-- Expected Output:
-- customer_name | spend
-- --------------+----------
-- Esha Retail   | 117300.00
-- Asha Traders  | 117200.00
--

-- Explanation:
-- Customers above average spend.

-- ==================================================
-- Program 06: CTE with a subquery
-- Topic: Multiple CTEs, CTE with JOIN, GROUP BY and Subqueries
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- Build an answer as a pipeline.

-- Syntax:
-- WITH a AS (...), b AS (SELECT ... FROM a) SELECT ... FROM b;

-- Query:
WITH eng AS (SELECT * FROM employees WHERE department_id = (SELECT department_id FROM departments WHERE department_name='Engineering'))
SELECT employee_name, salary FROM eng WHERE salary > (SELECT AVG(salary) FROM eng) ORDER BY salary DESC, employee_name;

-- Expected Output:
-- employee_name | salary
-- --------------+----------
-- Anita Rao     | 120000.00
--

-- Explanation:
-- A subquery inside and outside the CTE.
