-- Practice: CROSS JOIN  (08_SQL_Joins)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Departments × the values 2024 and 2025.
-- Solution:
SELECT d.department_name, y.yr FROM departments d CROSS JOIN (SELECT 2024 AS yr UNION ALL SELECT 2025) y ORDER BY d.department_id, y.yr;
-- Result:
-- department_name | yr
-- ----------------+-----
-- Engineering     | 2024
-- Engineering     | 2025
-- Data Analytics  | 2024
-- Data Analytics  | 2025
-- Sales           | 2024
-- Sales           | 2025
-- Human Resources | 2024
-- Human Resources | 2025
-- Legal           | 2024
-- Legal           | 2025
