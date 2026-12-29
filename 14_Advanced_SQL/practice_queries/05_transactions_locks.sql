-- Practice: Transactions, ACID, Isolation Levels, Locks and Deadlocks  (14_Advanced_SQL)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Show the lock wait timeout setting.
-- Solution:
SELECT @@innodb_lock_wait_timeout AS seconds;
-- Result:
-- seconds
-- -------
-- 50
