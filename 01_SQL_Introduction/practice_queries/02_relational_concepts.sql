-- Practice: Tables, Rows, Columns, Keys and Relationships  (01_SQL_Introduction)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Describe the departments table.
-- Solution:
DESCRIBE departments;
-- Result:
-- Field           | Type        | Null | Key | Default | Extra
-- ----------------+-------------+------+-----+---------+------
-- department_id   | int         | NO   | PRI | NULL    |
-- department_name | varchar(50) | NO   | UNI | NULL    |
-- location        | varchar(50) | NO   |     | NULL    |

-- Problem 2: Show each employee with the id of their manager.
-- Solution:
SELECT employee_name, manager_id FROM employees ORDER BY employee_id;
-- Result:
-- employee_name | manager_id
-- --------------+-----------
-- Anita Rao     | NULL
-- Rahul Sharma  | 1
-- Kamal Basha   | 1
-- Priya Nair    | 3
-- Vikram Singh  | 1
-- Sneha Iyer    | 5
-- Arjun Reddy   | 2
-- Meera Das     | 1
-- Farhan Ali    | 5
-- Divya Menon   | 3
-- Suresh Kumar  | 2
-- Neha Gupta    | 1

-- Problem 3: How many employees have a department?
-- Solution:
SELECT COUNT(department_id) AS with_department FROM employees;
-- Result:
-- with_department
-- ---------------
-- 11
