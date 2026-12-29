-- Practice: Views: Create, Update and Drop  (14_Advanced_SQL)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: View of delivered orders, count it, drop it.
-- Solution:
CREATE OR REPLACE VIEW v_delivered AS SELECT * FROM orders WHERE status='Delivered';
SELECT COUNT(*) AS n FROM v_delivered;
DROP VIEW v_delivered;
-- Result:
-- n
-- -
-- 9
