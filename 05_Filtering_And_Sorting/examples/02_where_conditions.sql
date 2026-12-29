-- WHERE, Multiple Conditions, Pattern Matching and NULL Handling  (05_Filtering_And_Sorting)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 05: Single condition
-- Topic: WHERE, Multiple Conditions, Pattern Matching and NULL Handling
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- You rarely need the whole table.

-- Syntax:
-- SELECT cols FROM t WHERE condition1 AND (condition2 OR condition3);

-- Query:
SELECT student_name, age FROM students WHERE age >= 21 ORDER BY age, student_name;

-- Expected Output:
-- student_name | age
-- -------------+----
-- Aarav        | 21
-- Deepika      | 21
-- Charan       | 22
-- Eshan        | 23
--

-- Explanation:
-- Students aged 21 or more.

-- ==================================================
-- Program 06: Multiple conditions
-- Topic: WHERE, Multiple Conditions, Pattern Matching and NULL Handling
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- You rarely need the whole table.

-- Syntax:
-- SELECT cols FROM t WHERE condition1 AND (condition2 OR condition3);

-- Query:
SELECT student_name, city, age FROM students WHERE city IN ('Bengaluru','Anantapur') AND (age < 21 OR admission_date < '2024-01-01') ORDER BY student_id;

-- Expected Output:
-- student_name | city      | age
-- -------------+-----------+----
-- Aarav        | Bengaluru | 21
-- Bhavya       | Anantapur | 20
-- Fathima      | Bengaluru | 20
-- Gokul        | Anantapur | 19
--

-- Explanation:
-- Parentheses group the OR.

-- ==================================================
-- Program 07: Pattern matching
-- Topic: WHERE, Multiple Conditions, Pattern Matching and NULL Handling
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- You rarely need the whole table.

-- Syntax:
-- SELECT cols FROM t WHERE condition1 AND (condition2 OR condition3);

-- Query:
SELECT student_name FROM students WHERE student_name LIKE '%a%a%' ORDER BY student_name;

-- Expected Output:
-- student_name
-- ------------
-- Aarav
-- Bhavya
-- Charan
-- Fathima
--

-- Explanation:
-- Names containing at least two letters a.

-- ==================================================
-- Program 08: Regular expression (MySQL)
-- Topic: WHERE, Multiple Conditions, Pattern Matching and NULL Handling
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- You rarely need the whole table.

-- Syntax:
-- SELECT cols FROM t WHERE condition1 AND (condition2 OR condition3);

-- Query:
SELECT student_name FROM students WHERE student_name REGEXP '^(A|B|C)' ORDER BY student_name;

-- Expected Output:
-- student_name
-- ------------
-- Aarav
-- Bhavya
-- Charan
--

-- Explanation:
-- `REGEXP` is MySQL syntax; PostgreSQL uses `~`.

-- ==================================================
-- Program 09: Handling NULL
-- Topic: WHERE, Multiple Conditions, Pattern Matching and NULL Handling
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- You rarely need the whole table.

-- Syntax:
-- SELECT cols FROM t WHERE condition1 AND (condition2 OR condition3);

-- Query:
SELECT student_name, COALESCE(city, 'Unknown') AS city FROM students WHERE city IS NULL OR city = 'Chennai' ORDER BY student_id;

-- Expected Output:
-- student_name | city
-- -------------+--------
-- Deepika      | Chennai
-- Eshan        | Unknown
--

-- Explanation:
-- Show a placeholder for missing values.
