-- Candidate, Composite, Alternate and Surrogate Keys  (02_Data_Types_And_Constraints)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
-- NOTE: some programs raise an error ON PURPOSE. In the mysql client use --force;
-- in Workbench, run those programs one at a time.

-- ==================================================
-- Program 15: Composite primary key
-- Topic: Candidate, Composite, Alternate and Surrogate Keys
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- Good keys keep rows unique and relationships stable.

-- Syntax:
-- PRIMARY KEY (col1, col2)
-- UNIQUE (col3, col4)

-- Query:
DROP TABLE IF EXISTS demo_seat;
CREATE TABLE demo_seat (show_id INT, seat_no INT, holder VARCHAR(30), PRIMARY KEY (show_id, seat_no));
INSERT INTO demo_seat VALUES (1,1,'Asha'),(1,2,'Ravi'),(2,1,'John');
SELECT * FROM demo_seat ORDER BY show_id, seat_no;

-- Expected Output:
-- show_id | seat_no | holder
-- --------+---------+-------
-- 1       | 1       | Asha
-- 1       | 2       | Ravi
-- 2       | 1       | John
--

-- Explanation:
-- Seat 1 may repeat across shows, not inside one show.

-- ==================================================
-- Program 16: Same pair twice
-- Topic: Candidate, Composite, Alternate and Surrogate Keys
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- Good keys keep rows unique and relationships stable.

-- Syntax:
-- PRIMARY KEY (col1, col2)
-- UNIQUE (col3, col4)

-- Query:
INSERT INTO demo_seat VALUES (1,1,'Mina');

-- Expected Error (on purpose):
-- ERROR 1062: Duplicate entry '1-1' for key 'demo_seat.PRIMARY'
--

-- Explanation:
-- The pair (1,1) is already taken. (Run the previous program first.)

-- ==================================================
-- Program 17: Test whether a column is a candidate key
-- Topic: Candidate, Composite, Alternate and Surrogate Keys
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- Good keys keep rows unique and relationships stable.

-- Syntax:
-- PRIMARY KEY (col1, col2)
-- UNIQUE (col3, col4)

-- Query:
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT student_id) AS distinct_students, COUNT(DISTINCT student_id, course_id) AS distinct_pairs FROM enrollments;

-- Expected Output:
-- total_rows | distinct_students | distinct_pairs
-- -----------+-------------------+---------------
-- 12         | 6                 | 12
--

-- Explanation:
-- Only the pair is as unique as the rows. Sample data can disprove a key, but only business rules can confirm one.
