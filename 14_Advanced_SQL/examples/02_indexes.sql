-- Indexes: Clustered, Secondary, Unique and Composite  (14_Advanced_SQL)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
-- NOTE: some programs raise an error ON PURPOSE. In the mysql client use --force;
-- in Workbench, run those programs one at a time.

-- ==================================================
-- Program 05: Composite index
-- Topic: Indexes: Clustered, Secondary, Unique and Composite
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To speed up filtering, joining and sorting.

-- Syntax:
-- CREATE [UNIQUE] INDEX name ON t (col1, col2);
-- DROP INDEX name ON t;
-- SHOW INDEX FROM t;

-- Query:
DROP TABLE IF EXISTS demo_idx;
CREATE TABLE demo_idx AS SELECT * FROM employees;
ALTER TABLE demo_idx ADD PRIMARY KEY (employee_id);
CREATE INDEX idx_dept_salary ON demo_idx (department_id, salary);
SELECT index_name, seq_in_index, column_name, non_unique FROM information_schema.statistics WHERE table_schema=DATABASE() AND table_name='demo_idx' ORDER BY index_name, seq_in_index;

-- Expected Output:
-- INDEX_NAME      | SEQ_IN_INDEX | COLUMN_NAME   | NON_UNIQUE
-- ----------------+--------------+---------------+-----------
-- idx_dept_salary | 1            | department_id | 1
-- idx_dept_salary | 2            | salary        | 1
-- PRIMARY         | 1            | employee_id   | 0
--

-- Explanation:
-- Lists the clustered primary key and the two-column index.

-- ==================================================
-- Program 06: Plan before and after
-- Topic: Indexes: Clustered, Secondary, Unique and Composite
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To speed up filtering, joining and sorting.

-- Syntax:
-- CREATE [UNIQUE] INDEX name ON t (col1, col2);
-- DROP INDEX name ON t;
-- SHOW INDEX FROM t;

-- Query:
EXPLAIN SELECT employee_name FROM demo_idx WHERE email='kamal@example.com';
CREATE UNIQUE INDEX idx_email ON demo_idx (email);
EXPLAIN SELECT employee_name FROM demo_idx WHERE email='kamal@example.com';

-- Expected Output:
-- id | select_type | table    | partitions | type | possible_keys | key  | key_len | ref  | rows | filtered | Extra
-- ---+-------------+----------+------------+------+---------------+------+---------+------+------+----------+------------
-- 1  | SIMPLE      | demo_idx | NULL       | ALL  | NULL          | NULL | NULL    | NULL | 12   | 10.0     | Using where
--
-- id | select_type | table    | partitions | type  | possible_keys | key       | key_len | ref   | rows | filtered | Extra
-- ---+-------------+----------+------------+-------+---------------+-----------+---------+-------+------+----------+------
-- 1  | SIMPLE      | demo_idx | NULL       | const | idx_email     | idx_email | 322     | const | 1    | 100.0    | NULL
--

-- Explanation:
-- The type changes from `ALL` (full scan) to `const`. (Run the previous program first.)

-- ==================================================
-- Program 07: Unique index rejects duplicates
-- Topic: Indexes: Clustered, Secondary, Unique and Composite
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To speed up filtering, joining and sorting.

-- Syntax:
-- CREATE [UNIQUE] INDEX name ON t (col1, col2);
-- DROP INDEX name ON t;
-- SHOW INDEX FROM t;

-- Query:
INSERT INTO demo_idx (employee_id, employee_name, email, salary, hire_date) VALUES (50,'X','kamal@example.com',1,'2025-01-01');

-- Expected Error (on purpose):
-- ERROR 1062: Duplicate entry 'kamal@example.com' for key 'demo_idx.idx_email'
--

-- Explanation:
-- A unique index also enforces a rule.

-- ==================================================
-- Program 08: Drop an index
-- Topic: Indexes: Clustered, Secondary, Unique and Composite
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To speed up filtering, joining and sorting.

-- Syntax:
-- CREATE [UNIQUE] INDEX name ON t (col1, col2);
-- DROP INDEX name ON t;
-- SHOW INDEX FROM t;

-- Query:
DROP INDEX idx_email ON demo_idx;
SELECT COUNT(DISTINCT index_name) AS indexes_left FROM information_schema.statistics WHERE table_schema=DATABASE() AND table_name='demo_idx';
DROP TABLE demo_idx;

-- Expected Output:
-- indexes_left
-- ------------
-- 2
--

-- Explanation:
-- Two indexes remain: PRIMARY and the composite one.
