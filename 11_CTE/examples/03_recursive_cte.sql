-- Recursive CTE  (11_CTE)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 07: Number series
-- Topic: Recursive CTE
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- For hierarchies and sequences.

-- Syntax:
-- WITH RECURSIVE name AS (
--     anchor_query
--     UNION ALL
--     recursive_query_referencing_name
-- )
-- SELECT * FROM name;

-- Query:
WITH RECURSIVE n AS (SELECT 1 AS x UNION ALL SELECT x+1 FROM n WHERE x < 5)
SELECT x FROM n ORDER BY x;

-- Expected Output:
-- x
-- -
-- 1
-- 2
-- 3
-- 4
-- 5
--

-- Explanation:
-- Generates 1 to 5.

-- ==================================================
-- Program 08: Organisation chart
-- Topic: Recursive CTE
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- For hierarchies and sequences.

-- Syntax:
-- WITH RECURSIVE name AS (
--     anchor_query
--     UNION ALL
--     recursive_query_referencing_name
-- )
-- SELECT * FROM name;

-- Query:
WITH RECURSIVE org AS (
    SELECT employee_id, employee_name, 1 AS level_no, CAST(employee_name AS CHAR(200)) AS path FROM employees WHERE manager_id IS NULL
    UNION ALL
    SELECT e.employee_id, e.employee_name, o.level_no+1, CONCAT(o.path,' > ',e.employee_name) FROM employees e JOIN org o ON e.manager_id=o.employee_id
)
SELECT level_no, path FROM org ORDER BY path;

-- Expected Output:
-- level_no | path
-- ---------+----------------------------------------
-- 1        | Anita Rao
-- 2        | Anita Rao > Kamal Basha
-- 3        | Anita Rao > Kamal Basha > Divya Menon
-- 3        | Anita Rao > Kamal Basha > Priya Nair
-- 2        | Anita Rao > Meera Das
-- 2        | Anita Rao > Neha Gupta
-- 2        | Anita Rao > Rahul Sharma
-- 3        | Anita Rao > Rahul Sharma > Arjun Reddy
-- 3        | Anita Rao > Rahul Sharma > Suresh Kumar
-- 2        | Anita Rao > Vikram Singh
-- 3        | Anita Rao > Vikram Singh > Farhan Ali
-- 3        | Anita Rao > Vikram Singh > Sneha Iyer
--

-- Explanation:
-- Walks from the top manager downwards. The CAST makes the path column wide enough.

-- ==================================================
-- Program 09: Calendar with zero-filled months
-- Topic: Recursive CTE
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- For hierarchies and sequences.

-- Syntax:
-- WITH RECURSIVE name AS (
--     anchor_query
--     UNION ALL
--     recursive_query_referencing_name
-- )
-- SELECT * FROM name;

-- Query:
WITH RECURSIVE months AS (SELECT DATE('2025-01-01') AS m UNION ALL SELECT DATE_ADD(m, INTERVAL 1 MONTH) FROM months WHERE m < '2025-08-01')
SELECT DATE_FORMAT(months.m,'%Y-%m') AS month_key, COUNT(o.order_id) AS orders_count FROM months LEFT JOIN orders o ON o.order_date >= months.m AND o.order_date < DATE_ADD(months.m, INTERVAL 1 MONTH) GROUP BY months.m ORDER BY months.m;

-- Expected Output:
-- month_key | orders_count
-- ----------+-------------
-- 2025-01   | 2
-- 2025-02   | 2
-- 2025-03   | 2
-- 2025-04   | 2
-- 2025-05   | 2
-- 2025-06   | 2
-- 2025-07   | 0
-- 2025-08   | 0
--

-- Explanation:
-- Months with no orders show 0.
