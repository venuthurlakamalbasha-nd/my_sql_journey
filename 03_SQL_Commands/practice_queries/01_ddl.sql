-- Practice: DDL: CREATE, ALTER, RENAME, TRUNCATE, DROP  (03_SQL_Commands)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Create demo_emp(id), add a name column, show columns, drop it.
-- Solution:
DROP TABLE IF EXISTS demo_emp;
CREATE TABLE demo_emp (id INT);
ALTER TABLE demo_emp ADD name VARCHAR(30);
SHOW COLUMNS FROM demo_emp;
DROP TABLE demo_emp;
-- Result:
-- Field | Type        | Null | Key | Default | Extra
-- ------+-------------+------+-----+---------+------
-- id    | int         | YES  |     | NULL    |
-- name  | varchar(30) | YES  |     | NULL    |
