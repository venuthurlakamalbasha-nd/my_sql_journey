-- LEFT JOIN  (08_SQL_Joins)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 04: Every department
-- Topic: LEFT JOIN
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To keep rows that have no partner.

-- Syntax:
-- SELECT cols FROM a LEFT JOIN b ON a.key = b.key;

-- Query:
SELECT d.department_name, e.employee_name FROM departments d LEFT JOIN employees e ON e.department_id=d.department_id ORDER BY d.department_id, e.employee_id;

-- Expected Output:
-- department_name | employee_name
-- ----------------+--------------
-- Engineering     | Anita Rao
-- Engineering     | Rahul Sharma
-- Engineering     | Arjun Reddy
-- Engineering     | Suresh Kumar
-- Data Analytics  | Kamal Basha
-- Data Analytics  | Priya Nair
-- Data Analytics  | Divya Menon
-- Sales           | Vikram Singh
-- Sales           | Sneha Iyer
-- Sales           | Farhan Ali
-- Human Resources | Meera Das
-- Legal           | NULL
--

-- Explanation:
-- Legal appears with NULL.

-- ==================================================
-- Program 05: Anti-join: find unmatched rows
-- Topic: LEFT JOIN
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To keep rows that have no partner.

-- Syntax:
-- SELECT cols FROM a LEFT JOIN b ON a.key = b.key;

-- Query:
SELECT c.customer_name FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id WHERE o.order_id IS NULL;

-- Expected Output:
-- customer_name
-- -------------
-- Imran Khan
--

-- Explanation:
-- Customers without orders.

-- ==================================================
-- Program 06: Filter in ON versus WHERE
-- Topic: LEFT JOIN
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To keep rows that have no partner.

-- Syntax:
-- SELECT cols FROM a LEFT JOIN b ON a.key = b.key;

-- Query:
SELECT c.customer_name, o.order_id FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id AND o.status='Pending' ORDER BY c.customer_id;
SELECT c.customer_name, o.order_id FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id WHERE o.status='Pending' ORDER BY c.customer_id;

-- Expected Output:
-- customer_name | order_id
-- --------------+---------
-- Asha Traders  | NULL
-- Bharat Stores | NULL
-- Chitra Mart   | 1012
-- Deepak Jain   | NULL
-- Esha Retail   | NULL
-- Ganesh Rao    | NULL
-- Harini S      | 1010
-- Imran Khan    | NULL
--
-- customer_name | order_id
-- --------------+---------
-- Chitra Mart   | 1012
-- Harini S      | 1010
--

-- Explanation:
-- The first keeps all customers; the second behaves like an inner join.
