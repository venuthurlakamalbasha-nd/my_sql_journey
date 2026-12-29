-- Practice: Triggers and Temporary Tables  (14_Advanced_SQL)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Temporary table of electronics, count rows.
-- Solution:
CREATE TEMPORARY TABLE tmp_e AS SELECT * FROM products WHERE category='Electronics';
SELECT COUNT(*) AS n FROM tmp_e;
DROP TEMPORARY TABLE tmp_e;
-- Result:
-- n
-- -
-- 4
