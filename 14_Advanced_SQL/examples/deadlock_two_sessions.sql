-- ==================================================
-- Program: Deadlock demonstration (MySQL InnoDB)
-- Topic: Locks and Deadlocks   Difficulty: Advanced
-- Running this file performs only the SETUP. Then type steps 1-4,
-- in order, into two separate query tabs (Session A and Session B).
-- ==================================================
USE sql_journey;
DROP TABLE IF EXISTS demo_dl;
CREATE TABLE demo_dl (id INT PRIMARY KEY, v INT);
INSERT INTO demo_dl VALUES (1,0),(2,0);

-- Step 1, Session A:
--   START TRANSACTION;
--   UPDATE demo_dl SET v = 1 WHERE id = 1;
-- Step 2, Session B:
--   START TRANSACTION;
--   UPDATE demo_dl SET v = 2 WHERE id = 2;
-- Step 3, Session A (this waits for B):
--   UPDATE demo_dl SET v = 1 WHERE id = 2;
-- Step 4, Session B (this closes the cycle):
--   UPDATE demo_dl SET v = 2 WHERE id = 1;
--
-- Expected: one session receives
--   ERROR 1213 (40001): Deadlock found when trying to get lock; try restarting transaction
-- and is rolled back; the other can then COMMIT.
-- Cleanup afterwards:  DROP TABLE demo_dl;
