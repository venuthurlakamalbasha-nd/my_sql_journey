-- One-to-One, One-to-Many, Many-to-Many, Keys and Integrity  (13_Database_Design)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
SET SQL_SAFE_UPDATES = 0;  -- MySQL Workbench blocks some demo UPDATE/DELETE statements otherwise
-- NOTE: some programs raise an error ON PURPOSE. In the mysql client use --force;
-- in Workbench, run those programs one at a time.

-- ==================================================
-- Program 04: One-to-one
-- Topic: One-to-One, One-to-Many, Many-to-Many, Keys and Integrity
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- Cardinality decides where foreign keys go.

-- Syntax:
-- 1:1  child FK declared UNIQUE (or FK = PK)
-- 1:N  FK on the "many" side
-- M:N  junction table with two FKs and a composite key

-- Query:
DROP TABLE IF EXISTS demo_passport, demo_person;
CREATE TABLE demo_person (person_id INT PRIMARY KEY, name VARCHAR(30));
CREATE TABLE demo_passport (person_id INT PRIMARY KEY, passport_code VARCHAR(20) NOT NULL UNIQUE, FOREIGN KEY (person_id) REFERENCES demo_person(person_id) ON DELETE CASCADE);
INSERT INTO demo_person VALUES (1,'Ravi'),(2,'Mina');
INSERT INTO demo_passport VALUES (1,'SAMPLE-001');
SELECT p.name, q.passport_code FROM demo_person p LEFT JOIN demo_passport q USING(person_id) ORDER BY p.person_id;

-- Expected Output:
-- name | passport_code
-- -----+--------------
-- Ravi | SAMPLE-001
-- Mina | NULL
--

-- Explanation:
-- Using the parent key as the child primary key guarantees at most one.

-- ==================================================
-- Program 05: Many-to-many through a junction table
-- Topic: One-to-One, One-to-Many, Many-to-Many, Keys and Integrity
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- Cardinality decides where foreign keys go.

-- Syntax:
-- 1:1  child FK declared UNIQUE (or FK = PK)
-- 1:N  FK on the "many" side
-- M:N  junction table with two FKs and a composite key

-- Query:
SELECT s.student_name, c.course_name FROM enrollments e JOIN students s USING(student_id) JOIN courses c USING(course_id) WHERE s.student_id IN (1,2) ORDER BY s.student_id, c.course_id;

-- Expected Output:
-- student_name | course_name
-- -------------+-------------------
-- Aarav        | SQL Fundamentals
-- Aarav        | Python Programming
-- Bhavya       | SQL Fundamentals
-- Bhavya       | Statistics
--

-- Explanation:
-- `enrollments` resolves the relationship.

-- ==================================================
-- Program 06: ON DELETE CASCADE
-- Topic: One-to-One, One-to-Many, Many-to-Many, Keys and Integrity
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- Cardinality decides where foreign keys go.

-- Syntax:
-- 1:1  child FK declared UNIQUE (or FK = PK)
-- 1:N  FK on the "many" side
-- M:N  junction table with two FKs and a composite key

-- Query:
DELETE FROM demo_person WHERE person_id=1;
SELECT COUNT(*) AS passports_left FROM demo_passport;
DROP TABLE demo_passport, demo_person;

-- Expected Output:
-- passports_left
-- --------------
-- 0
--

-- Explanation:
-- Deleting the parent removes the child. (Run the one-to-one program first.)

-- ==================================================
-- Program 07: RESTRICT protects parents
-- Topic: One-to-One, One-to-Many, Many-to-Many, Keys and Integrity
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- Cardinality decides where foreign keys go.

-- Syntax:
-- 1:1  child FK declared UNIQUE (or FK = PK)
-- 1:N  FK on the "many" side
-- M:N  junction table with two FKs and a composite key

-- Query:
DELETE FROM departments WHERE department_id=1;

-- Expected Error (on purpose):
-- ERROR 1451: Cannot delete or update a parent row: a foreign key constraint fails (`sql_journey`.`employees`, CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`))
--

-- Explanation:
-- Employees still refer to department 1.
