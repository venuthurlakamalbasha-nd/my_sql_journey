-- Transactions, ACID, Isolation Levels, Locks and Deadlocks  (14_Advanced_SQL)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
SET SQL_SAFE_UPDATES = 0;  -- MySQL Workbench blocks some demo UPDATE/DELETE statements otherwise

-- ==================================================
-- Program 17: Check and set the isolation level
-- Topic: Transactions, ACID, Isolation Levels, Locks and Deadlocks
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Many users change data at once.

-- Syntax:
-- SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
-- START TRANSACTION;
-- SELECT ... FOR UPDATE;   -- or FOR SHARE
-- COMMIT;

-- Query:
SELECT @@transaction_isolation AS before_change;
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
SELECT @@transaction_isolation AS after_change;
SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;

-- Expected Output:
-- before_change
-- ---------------
-- REPEATABLE-READ
--
-- after_change
-- --------------
-- READ-COMMITTED
--

-- Explanation:
-- Changes apply to this session only.

-- ==================================================
-- Program 18: Atomic transfer with a row lock
-- Topic: Transactions, ACID, Isolation Levels, Locks and Deadlocks
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Many users change data at once.

-- Syntax:
-- SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
-- START TRANSACTION;
-- SELECT ... FOR UPDATE;   -- or FOR SHARE
-- COMMIT;

-- Query:
DROP TABLE IF EXISTS demo_acct;
CREATE TABLE demo_acct (id INT PRIMARY KEY, balance INT NOT NULL CHECK (balance>=0));
INSERT INTO demo_acct VALUES (1,500),(2,100);
START TRANSACTION;
SELECT balance FROM demo_acct WHERE id=1 FOR UPDATE;
UPDATE demo_acct SET balance=balance-300 WHERE id=1;
UPDATE demo_acct SET balance=balance+300 WHERE id=2;
COMMIT;
SELECT * FROM demo_acct ORDER BY id;

-- Expected Output:
-- balance
-- -------
-- 500
--
-- id | balance
-- ---+--------
-- 1  | 200
-- 2  | 400
--

-- Explanation:
-- `FOR UPDATE` blocks other writers until commit.

-- ==================================================
-- Program 19: Consistency: a failed step is rolled back
-- Topic: Transactions, ACID, Isolation Levels, Locks and Deadlocks
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Many users change data at once.

-- Syntax:
-- SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
-- START TRANSACTION;
-- SELECT ... FOR UPDATE;   -- or FOR SHARE
-- COMMIT;

-- Query:
START TRANSACTION;
UPDATE demo_acct SET balance=balance+1000 WHERE id=1;
ROLLBACK;
SELECT * FROM demo_acct ORDER BY id;
DROP TABLE demo_acct;

-- Expected Output:
-- id | balance
-- ---+--------
-- 1  | 200
-- 2  | 400
--

-- Explanation:
-- Balances are unchanged. (Run the previous program first.)
