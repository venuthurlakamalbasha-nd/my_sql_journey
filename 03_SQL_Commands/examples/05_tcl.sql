-- TCL: COMMIT, ROLLBACK, SAVEPOINT  (03_SQL_Commands)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
SET SQL_SAFE_UPDATES = 0;  -- MySQL Workbench blocks some demo UPDATE/DELETE statements otherwise

-- ==================================================
-- Program 15: COMMIT
-- Topic: TCL: COMMIT, ROLLBACK, SAVEPOINT
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- A money transfer must never debit one account without crediting the other.

-- Syntax:
-- START TRANSACTION;
-- SAVEPOINT name;
-- ROLLBACK TO SAVEPOINT name;
-- COMMIT;   -- or ROLLBACK;

-- Query:
DROP TABLE IF EXISTS demo_wallet;
CREATE TABLE demo_wallet (owner VARCHAR(20) PRIMARY KEY, balance INT CHECK (balance >= 0));
INSERT INTO demo_wallet VALUES ('asha',1000),('ravi',500);
START TRANSACTION;
UPDATE demo_wallet SET balance = balance - 200 WHERE owner='asha';
UPDATE demo_wallet SET balance = balance + 200 WHERE owner='ravi';
COMMIT;
SELECT * FROM demo_wallet ORDER BY owner;

-- Expected Output:
-- owner | balance
-- ------+--------
-- asha  | 800
-- ravi  | 700
--

-- Explanation:
-- Both changes are saved together.

-- ==================================================
-- Program 16: ROLLBACK
-- Topic: TCL: COMMIT, ROLLBACK, SAVEPOINT
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- A money transfer must never debit one account without crediting the other.

-- Syntax:
-- START TRANSACTION;
-- SAVEPOINT name;
-- ROLLBACK TO SAVEPOINT name;
-- COMMIT;   -- or ROLLBACK;

-- Query:
START TRANSACTION;
DELETE FROM demo_wallet;
ROLLBACK;
SELECT * FROM demo_wallet ORDER BY owner;

-- Expected Output:
-- owner | balance
-- ------+--------
-- asha  | 800
-- ravi  | 700
--

-- Explanation:
-- The delete is undone. (Run the previous program first.)

-- ==================================================
-- Program 17: SAVEPOINT
-- Topic: TCL: COMMIT, ROLLBACK, SAVEPOINT
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- A money transfer must never debit one account without crediting the other.

-- Syntax:
-- START TRANSACTION;
-- SAVEPOINT name;
-- ROLLBACK TO SAVEPOINT name;
-- COMMIT;   -- or ROLLBACK;

-- Query:
START TRANSACTION;
UPDATE demo_wallet SET balance = balance + 50 WHERE owner='asha';
SAVEPOINT after_bonus;
UPDATE demo_wallet SET balance = 0 WHERE owner='ravi';
ROLLBACK TO SAVEPOINT after_bonus;
COMMIT;
SELECT * FROM demo_wallet ORDER BY owner;
DROP TABLE demo_wallet;

-- Expected Output:
-- owner | balance
-- ------+--------
-- asha  | 850
-- ravi  | 700
--

-- Explanation:
-- Only the change after the savepoint is undone.
