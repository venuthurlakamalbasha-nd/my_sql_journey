-- Practice: TCL: COMMIT, ROLLBACK, SAVEPOINT  (03_SQL_Commands)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Insert a row in a transaction, roll back and count.
-- Solution:
DROP TABLE IF EXISTS demo_t;
CREATE TABLE demo_t (x INT);
START TRANSACTION;
INSERT INTO demo_t VALUES (1);
ROLLBACK;
SELECT COUNT(*) AS c FROM demo_t;
DROP TABLE demo_t;
-- Result:
-- c
-- -
-- 0
