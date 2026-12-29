-- Classic Problems: Nth Highest Salary and Duplicates  (09_SQL_Subqueries)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
SET SQL_SAFE_UPDATES = 0;  -- MySQL Workbench blocks some demo UPDATE/DELETE statements otherwise

-- ==================================================
-- Program 16: Second-highest salary
-- Topic: Classic Problems: Nth Highest Salary and Duplicates
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- They test NULL handling, ties and grouping.

-- Syntax:
-- SELECT MAX(salary) FROM t WHERE salary < (SELECT MAX(salary) FROM t);

-- Query:
SELECT MAX(salary) AS second_highest FROM employees WHERE salary < (SELECT MAX(salary) FROM employees);

-- Expected Output:
-- second_highest
-- --------------
-- 90000.00
--

-- Explanation:
-- Returns NULL if there is no second value.

-- ==================================================
-- Program 17: Third-highest salary
-- Topic: Classic Problems: Nth Highest Salary and Duplicates
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- They test NULL handling, ties and grouping.

-- Syntax:
-- SELECT MAX(salary) FROM t WHERE salary < (SELECT MAX(salary) FROM t);

-- Query:
SELECT DISTINCT salary AS third_highest FROM employees ORDER BY salary DESC LIMIT 1 OFFSET 2;

-- Expected Output:
-- third_highest
-- -------------
-- 85000.00
--

-- Explanation:
-- DISTINCT handles ties.

-- ==================================================
-- Program 18: Nth highest with a correlated subquery
-- Topic: Classic Problems: Nth Highest Salary and Duplicates
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- They test NULL handling, ties and grouping.

-- Syntax:
-- SELECT MAX(salary) FROM t WHERE salary < (SELECT MAX(salary) FROM t);

-- Query:
SELECT DISTINCT salary FROM employees e WHERE 2 = (SELECT COUNT(DISTINCT salary) FROM employees x WHERE x.salary > e.salary);

-- Expected Output:
-- salary
-- --------
-- 85000.00
--

-- Explanation:
-- N-1 = 2 higher values means third highest.

-- ==================================================
-- Program 19: Above average salary
-- Topic: Classic Problems: Nth Highest Salary and Duplicates
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- They test NULL handling, ties and grouping.

-- Syntax:
-- SELECT MAX(salary) FROM t WHERE salary < (SELECT MAX(salary) FROM t);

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
--

-- Explanation:
-- Company-wide average.

-- ==================================================
-- Program 20: Find and remove duplicates
-- Topic: Classic Problems: Nth Highest Salary and Duplicates
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- They test NULL handling, ties and grouping.

-- Syntax:
-- SELECT MAX(salary) FROM t WHERE salary < (SELECT MAX(salary) FROM t);

-- Query:
DROP TABLE IF EXISTS demo_contacts;
CREATE TABLE demo_contacts (id INT AUTO_INCREMENT PRIMARY KEY, email VARCHAR(50));
INSERT INTO demo_contacts (email) VALUES ('a@x.com'),('b@x.com'),('a@x.com'),('a@x.com');
SELECT email, COUNT(*) AS copies FROM demo_contacts GROUP BY email HAVING COUNT(*)>1;
DELETE d FROM demo_contacts d JOIN demo_contacts k ON k.email=d.email AND k.id<d.id;
SELECT * FROM demo_contacts ORDER BY id;
DROP TABLE demo_contacts;

-- Expected Output:
-- email   | copies
-- --------+-------
-- a@x.com | 3
--
-- id | email
-- ---+--------
-- 1  | a@x.com
-- 2  | b@x.com
--

-- Explanation:
-- Keeps the smallest id of each email (MySQL multi-table DELETE).
