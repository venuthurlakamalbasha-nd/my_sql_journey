-- Example queries: Scenario Based interview questions
USE sql_journey;

-- ==================================================
-- Question 96: Find customers who never ordered.
-- Topic: Scenario Based
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: Use an anti-join.
-- Syntax: see the query below.

-- Query:
SELECT customer_name FROM customers c WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.customer_id=c.customer_id);

-- Expected Output:
-- customer_name
-- -------------
-- Imran Khan

-- Explanation:
-- NOT EXISTS reads naturally.

-- ==================================================
-- Question 98: How would you find the latest order per customer?
-- Topic: Scenario Based
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: ROW_NUMBER by customer ordered by date.
-- Syntax: see the query below.

-- Query:
WITH r AS (SELECT customer_id, order_date, ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_date DESC) AS rn FROM orders) SELECT customer_id, order_date FROM r WHERE rn=1 ORDER BY customer_id;

-- Expected Output:
-- customer_id | order_date
-- ------------+-----------
-- 1           | 2025-05-09
-- 2           | 2025-04-02
-- 3           | 2025-06-27
-- 4           | 2025-03-07
-- 5           | 2025-06-14
-- 6           | 2025-04-22
-- 7           | 2025-05-30

-- Explanation:
-- Filter to 1.

-- ==================================================
-- Question 103: How do you find employees earning more than their manager?
-- Topic: Scenario Based
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: Self join on manager_id.
-- Syntax: see the query below.

-- Query:
SELECT e.employee_name FROM employees e JOIN employees m ON m.employee_id=e.manager_id WHERE e.salary>m.salary;

-- Expected Output:
-- employee_name
-- -------------
-- Divya Menon

-- Explanation:
-- Compare the two salaries.
