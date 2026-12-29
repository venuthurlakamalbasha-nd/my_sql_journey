-- Constraints: NOT NULL, UNIQUE, PRIMARY KEY, FOREIGN KEY, CHECK, DEFAULT, AUTO_INCREMENT  (02_Data_Types_And_Constraints)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
-- NOTE: some programs raise an error ON PURPOSE. In the mysql client use --force;
-- in Workbench, run those programs one at a time.

-- ==================================================
-- Program 10: DEFAULT and AUTO_INCREMENT
-- Topic: Constraints: NOT NULL, UNIQUE, PRIMARY KEY, FOREIGN KEY, CHECK, DEFAULT, AUTO_INCREMENT
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Bad data is stopped at the source, whichever application writes it.

-- Syntax:
-- CREATE TABLE t (
--   id INT AUTO_INCREMENT PRIMARY KEY,
--   email VARCHAR(80) NOT NULL UNIQUE,
--   age INT CHECK (age >= 18),
--   status VARCHAR(10) DEFAULT 'new',
--   dept_id INT,

-- Query:
DROP TABLE IF EXISTS demo_member;
CREATE TABLE demo_member (member_id INT AUTO_INCREMENT PRIMARY KEY, email VARCHAR(80) NOT NULL UNIQUE, age INT CHECK (age >= 18), status VARCHAR(10) DEFAULT 'new');
INSERT INTO demo_member (email, age) VALUES ('a@x.com', 22), ('b@x.com', 30);
INSERT INTO demo_member (email, age, status) VALUES ('c@x.com', 25, NULL);
SELECT * FROM demo_member ORDER BY member_id;

-- Expected Output:
-- member_id | email   | age | status
-- ----------+---------+-----+-------
-- 1         | a@x.com | 22  | new
-- 2         | b@x.com | 30  | new
-- 3         | c@x.com | 25  | NULL
--

-- Explanation:
-- Ids are generated. Omitted status gets `new`; an explicit NULL stays NULL.

-- ==================================================
-- Program 11: UNIQUE violation
-- Topic: Constraints: NOT NULL, UNIQUE, PRIMARY KEY, FOREIGN KEY, CHECK, DEFAULT, AUTO_INCREMENT
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Bad data is stopped at the source, whichever application writes it.

-- Syntax:
-- CREATE TABLE t (
--   id INT AUTO_INCREMENT PRIMARY KEY,
--   email VARCHAR(80) NOT NULL UNIQUE,
--   age INT CHECK (age >= 18),
--   status VARCHAR(10) DEFAULT 'new',
--   dept_id INT,

-- Query:
INSERT INTO demo_member (email, age) VALUES ('a@x.com', 40);

-- Expected Error (on purpose):
-- ERROR 1062: Duplicate entry 'a@x.com' for key 'demo_member.email'
--

-- Explanation:
-- The email already exists. (Run the previous program first.)

-- ==================================================
-- Program 12: CHECK violation
-- Topic: Constraints: NOT NULL, UNIQUE, PRIMARY KEY, FOREIGN KEY, CHECK, DEFAULT, AUTO_INCREMENT
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Bad data is stopped at the source, whichever application writes it.

-- Syntax:
-- CREATE TABLE t (
--   id INT AUTO_INCREMENT PRIMARY KEY,
--   email VARCHAR(80) NOT NULL UNIQUE,
--   age INT CHECK (age >= 18),
--   status VARCHAR(10) DEFAULT 'new',
--   dept_id INT,

-- Query:
INSERT INTO demo_member (email, age) VALUES ('d@x.com', 12);

-- Expected Error (on purpose):
-- ERROR 3819: Check constraint 'demo_member_chk_1' is violated.
--

-- Explanation:
-- Age 12 breaks `CHECK (age >= 18)`.

-- ==================================================
-- Program 13: NOT NULL violation
-- Topic: Constraints: NOT NULL, UNIQUE, PRIMARY KEY, FOREIGN KEY, CHECK, DEFAULT, AUTO_INCREMENT
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Bad data is stopped at the source, whichever application writes it.

-- Syntax:
-- CREATE TABLE t (
--   id INT AUTO_INCREMENT PRIMARY KEY,
--   email VARCHAR(80) NOT NULL UNIQUE,
--   age INT CHECK (age >= 18),
--   status VARCHAR(10) DEFAULT 'new',
--   dept_id INT,

-- Query:
INSERT INTO demo_member (email, age) VALUES (NULL, 20);

-- Expected Error (on purpose):
-- ERROR 1048: Column 'email' cannot be null
--

-- Explanation:
-- `email` is mandatory.

-- ==================================================
-- Program 14: FOREIGN KEY violation
-- Topic: Constraints: NOT NULL, UNIQUE, PRIMARY KEY, FOREIGN KEY, CHECK, DEFAULT, AUTO_INCREMENT
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Bad data is stopped at the source, whichever application writes it.

-- Syntax:
-- CREATE TABLE t (
--   id INT AUTO_INCREMENT PRIMARY KEY,
--   email VARCHAR(80) NOT NULL UNIQUE,
--   age INT CHECK (age >= 18),
--   status VARCHAR(10) DEFAULT 'new',
--   dept_id INT,

-- Query:
INSERT INTO employees VALUES (99,'Test','t@x.com',42,NULL,1000,'2025-01-01',NULL);

-- Expected Error (on purpose):
-- ERROR 1452: Cannot add or update a child row: a foreign key constraint fails (`sql_journey`.`employees`, CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`))
--

-- Explanation:
-- Department 42 does not exist, so referential integrity blocks the row.
