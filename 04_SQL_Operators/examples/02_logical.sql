-- Logical Operators: AND, OR, NOT  (04_SQL_Operators)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 07: AND
-- Topic: Logical Operators: AND, OR, NOT
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Real questions have several conditions.

-- Syntax:
-- WHERE a AND (b OR c) AND NOT d

-- Query:
SELECT employee_name FROM employees WHERE department_id = 1 AND salary > 80000 ORDER BY employee_id;

-- Expected Output:
-- employee_name
-- -------------
-- Anita Rao
-- Rahul Sharma
-- Arjun Reddy
--

-- Explanation:
-- Both must be true.

-- ==================================================
-- Program 08: OR
-- Topic: Logical Operators: AND, OR, NOT
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Real questions have several conditions.

-- Syntax:
-- WHERE a AND (b OR c) AND NOT d

-- Query:
SELECT employee_name, city FROM employees WHERE city = 'Mumbai' OR city = 'Chennai' ORDER BY employee_id;

-- Expected Output:
-- employee_name | city
-- --------------+--------
-- Vikram Singh  | Mumbai
-- Sneha Iyer    | Chennai
-- Farhan Ali    | Mumbai
-- Suresh Kumar  | Chennai
--

-- Explanation:
-- Either city.

-- ==================================================
-- Program 09: NOT
-- Topic: Logical Operators: AND, OR, NOT
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Real questions have several conditions.

-- Syntax:
-- WHERE a AND (b OR c) AND NOT d

-- Query:
SELECT employee_name, department_id FROM employees WHERE NOT department_id = 1 ORDER BY employee_id;

-- Expected Output:
-- employee_name | department_id
-- --------------+--------------
-- Kamal Basha   | 2
-- Priya Nair    | 2
-- Vikram Singh  | 3
-- Sneha Iyer    | 3
-- Meera Das     | 4
-- Farhan Ali    | 3
-- Divya Menon   | 2
--

-- Explanation:
-- The employee with NULL department is also excluded, because NOT unknown is unknown.

-- ==================================================
-- Program 10: Without parentheses
-- Topic: Logical Operators: AND, OR, NOT
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Real questions have several conditions.

-- Syntax:
-- WHERE a AND (b OR c) AND NOT d

-- Query:
SELECT employee_name, department_id, salary FROM employees WHERE department_id = 1 OR department_id = 3 AND salary > 80000 ORDER BY employee_id;

-- Expected Output:
-- employee_name | department_id | salary
-- --------------+---------------+----------
-- Anita Rao     | 1             | 120000.00
-- Rahul Sharma  | 1             | 85000.00
-- Vikram Singh  | 3             | 90000.00
-- Arjun Reddy   | 1             | 85000.00
-- Suresh Kumar  | 1             | 78000.00
--

-- Explanation:
-- AND binds first, so every department 1 row is returned.

-- ==================================================
-- Program 11: With parentheses
-- Topic: Logical Operators: AND, OR, NOT
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Real questions have several conditions.

-- Syntax:
-- WHERE a AND (b OR c) AND NOT d

-- Query:
SELECT employee_name, department_id, salary FROM employees WHERE (department_id = 1 OR department_id = 3) AND salary > 80000 ORDER BY employee_id;

-- Expected Output:
-- employee_name | department_id | salary
-- --------------+---------------+----------
-- Anita Rao     | 1             | 120000.00
-- Rahul Sharma  | 1             | 85000.00
-- Vikram Singh  | 3             | 90000.00
-- Arjun Reddy   | 1             | 85000.00
--

-- Explanation:
-- Now the salary rule applies to both departments.
