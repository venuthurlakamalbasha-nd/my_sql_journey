-- Date and Time Types: DATE, TIME, DATETIME, TIMESTAMP  (02_Data_Types_And_Constraints)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
-- NOTE: some programs raise an error ON PURPOSE. In the mysql client use --force;
-- in Workbench, run those programs one at a time.

-- ==================================================
-- Program 07: DATETIME versus TIMESTAMP across time zones
-- Topic: Date and Time Types: DATE, TIME, DATETIME, TIMESTAMP
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Real date types allow sorting, filtering and date arithmetic.

-- Syntax:
-- hire_date DATE
-- created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

-- Query:
DROP TABLE IF EXISTS demo_time;
CREATE TABLE demo_time (dt DATETIME, ts TIMESTAMP);
SET time_zone = '+05:30';
INSERT INTO demo_time VALUES ('2025-01-01 10:00:00','2025-01-01 10:00:00');
SET time_zone = '+00:00';
SELECT dt, ts FROM demo_time;
SET time_zone = 'SYSTEM';
DROP TABLE demo_time;

-- Expected Output:
-- dt                  | ts
-- --------------------+--------------------
-- 2025-01-01 10:00:00 | 2025-01-01 04:30:00
--

-- Explanation:
-- `DATETIME` is unchanged; `TIMESTAMP` is converted to the new zone.

-- ==================================================
-- Program 08: Filter by a date range
-- Topic: Date and Time Types: DATE, TIME, DATETIME, TIMESTAMP
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Real date types allow sorting, filtering and date arithmetic.

-- Syntax:
-- hire_date DATE
-- created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

-- Query:
SELECT employee_name, hire_date FROM employees
WHERE hire_date >= '2023-01-01' AND hire_date < '2024-01-01'
ORDER BY hire_date;

-- Expected Output:
-- employee_name | hire_date
-- --------------+-----------
-- Kamal Basha   | 2023-01-10
-- Sneha Iyer    | 2023-06-05
-- Suresh Kumar  | 2023-08-21
--

-- Explanation:
-- A half-open range selects the whole year and can use an index.

-- ==================================================
-- Program 09: Invalid date
-- Topic: Date and Time Types: DATE, TIME, DATETIME, TIMESTAMP
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- Real date types allow sorting, filtering and date arithmetic.

-- Syntax:
-- hire_date DATE
-- created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

-- Query:
DROP TABLE IF EXISTS demo_d;
CREATE TABLE demo_d (d DATE);
INSERT INTO demo_d VALUES ('2025-02-30');
DROP TABLE demo_d;

-- Expected Error (on purpose):
-- ERROR 1292: Incorrect date value: '2025-02-30' for column 'd' at row 1
--

-- Explanation:
-- February 30 does not exist, so strict mode rejects it.
