-- Database Design and ER Diagrams  (13_Database_Design)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
SET SQL_SAFE_UPDATES = 0;  -- MySQL Workbench blocks some demo UPDATE/DELETE statements otherwise

-- ==================================================
-- Program 01: Library: entities become tables
-- Topic: Database Design and ER Diagrams
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- A good design prevents duplicate and contradictory data.

-- Syntax:
-- 1. Collect requirements  2. Find entities  3. List attributes
-- 4. Define relationships  5. Choose keys   6. Normalise  7. Add constraints and indexes

-- Query:
DROP TABLE IF EXISTS demo_loan, demo_lib_book, demo_lib_member;
CREATE TABLE demo_lib_member (member_id INT PRIMARY KEY, name VARCHAR(50) NOT NULL);
CREATE TABLE demo_lib_book (book_id INT PRIMARY KEY, title VARCHAR(100) NOT NULL);
CREATE TABLE demo_loan (loan_id INT PRIMARY KEY, member_id INT NOT NULL, book_id INT NOT NULL, loaned_on DATE NOT NULL, returned_on DATE,
  FOREIGN KEY (member_id) REFERENCES demo_lib_member(member_id), FOREIGN KEY (book_id) REFERENCES demo_lib_book(book_id));
SHOW TABLES LIKE 'demo\_l%';

-- Expected Output:
-- Tables_in_sql_journey (demo\_l%)
-- --------------------------------
-- demo_lib_book
-- demo_lib_member
-- demo_loan
--

-- Explanation:
-- A loan is itself an entity linking members and books.

-- ==================================================
-- Program 02: Use the design
-- Topic: Database Design and ER Diagrams
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- A good design prevents duplicate and contradictory data.

-- Syntax:
-- 1. Collect requirements  2. Find entities  3. List attributes
-- 4. Define relationships  5. Choose keys   6. Normalise  7. Add constraints and indexes

-- Query:
DELETE FROM demo_loan; DELETE FROM demo_lib_member; DELETE FROM demo_lib_book;
INSERT INTO demo_lib_member VALUES (1,'Asha');
INSERT INTO demo_lib_book VALUES (10,'SQL Basics');
INSERT INTO demo_loan VALUES (100,1,10,'2025-03-01',NULL);
SELECT m.name, b.title, l.loaned_on, l.returned_on FROM demo_loan l JOIN demo_lib_member m USING(member_id) JOIN demo_lib_book b USING(book_id);

-- Expected Output:
-- name | title      | loaned_on  | returned_on
-- -----+------------+------------+------------
-- Asha | SQL Basics | 2025-03-01 | NULL
--

-- Explanation:
-- A NULL return date means the book is still out. (Run the previous program first.)

-- ==================================================
-- Program 03: Inspect foreign keys
-- Topic: Database Design and ER Diagrams
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- A good design prevents duplicate and contradictory data.

-- Syntax:
-- 1. Collect requirements  2. Find entities  3. List attributes
-- 4. Define relationships  5. Choose keys   6. Normalise  7. Add constraints and indexes

-- Query:
SELECT table_name AS child, column_name AS fk_column, referenced_table_name AS parent FROM information_schema.key_column_usage WHERE table_schema='sql_journey' AND referenced_table_name IS NOT NULL AND table_name IN ('orders','order_items','employees') ORDER BY table_name, column_name;

-- Expected Output:
-- child       | fk_column     | parent
-- ------------+---------------+------------
-- employees   | department_id | departments
-- employees   | manager_id    | employees
-- order_items | order_id      | orders
-- order_items | product_id    | products
-- orders      | customer_id   | customers
--

-- Explanation:
-- The data dictionary records every relationship.
