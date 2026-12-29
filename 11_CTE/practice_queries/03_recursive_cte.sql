-- Practice: Recursive CTE  (11_CTE)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: All reports under Anita's manager id 3 (direct and indirect).
-- Solution:
WITH RECURSIVE t AS (SELECT employee_id, employee_name FROM employees WHERE manager_id=3 UNION ALL SELECT e.employee_id, e.employee_name FROM employees e JOIN t ON e.manager_id=t.employee_id) SELECT * FROM t ORDER BY employee_id;
-- Result:
-- employee_id | employee_name
-- ------------+--------------
-- 4           | Priya Nair
-- 10          | Divya Menon

-- Problem 2: Factorials of 1 to 5.
-- Solution:
WITH RECURSIVE f AS (SELECT 1 AS n, 1 AS fact UNION ALL SELECT n+1, fact*(n+1) FROM f WHERE n<5) SELECT * FROM f ORDER BY n;
-- Result:
-- n | fact
-- --+-----
-- 1 | 1
-- 2 | 2
-- 3 | 6
-- 4 | 24
-- 5 | 120

-- Problem 3: Dates of the first week of 2025.
-- Solution:
WITH RECURSIVE d AS (SELECT DATE('2025-01-01') AS dt UNION ALL SELECT DATE_ADD(dt, INTERVAL 1 DAY) FROM d WHERE dt<'2025-01-07') SELECT dt FROM d ORDER BY dt;
-- Result:
-- dt
-- ----------
-- 2025-01-01
-- 2025-01-02
-- 2025-01-03
-- 2025-01-04
-- 2025-01-05
-- 2025-01-06
-- 2025-01-07
