-- String Functions  (06_SQL_Functions)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 01: CONCAT
-- Topic: String Functions
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To clean, combine and search text.

-- Syntax:
-- CONCAT(a,b)  LENGTH(s)  CHAR_LENGTH(s)  UPPER(s)  LOWER(s)
-- SUBSTRING(s,start,len)  LEFT(s,n)  RIGHT(s,n)
-- TRIM(s)  LTRIM(s)  RTRIM(s)  REPLACE(s,from,to)  REVERSE(s)
-- INSTR(s,sub)  LOCATE(sub,s[,start])

-- Query:
SELECT CONCAT(employee_name,' <',email,'>') AS contact FROM employees WHERE employee_id<=3 ORDER BY employee_id;

-- Expected Output:
-- contact
-- --------------------------------
-- Anita Rao <anita@example.com>
-- Rahul Sharma <rahul@example.com>
-- Kamal Basha <kamal@example.com>
--

-- Explanation:
-- Joins strings. Any NULL argument gives NULL.

-- ==================================================
-- Program 02: LENGTH and CHAR_LENGTH
-- Topic: String Functions
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To clean, combine and search text.

-- Syntax:
-- CONCAT(a,b)  LENGTH(s)  CHAR_LENGTH(s)  UPPER(s)  LOWER(s)
-- SUBSTRING(s,start,len)  LEFT(s,n)  RIGHT(s,n)
-- TRIM(s)  LTRIM(s)  RTRIM(s)  REPLACE(s,from,to)  REVERSE(s)
-- INSTR(s,sub)  LOCATE(sub,s[,start])

-- Query:
SELECT LENGTH('Kamal') AS len_bytes, CHAR_LENGTH('Kamal') AS len_chars, LENGTH('é') AS bytes_e, CHAR_LENGTH('é') AS chars_e;

-- Expected Output:
-- len_bytes | len_chars | bytes_e | chars_e
-- ----------+-----------+---------+--------
-- 5         | 5         | 2       | 1
--

-- Explanation:
-- They differ for multi-byte characters.

-- ==================================================
-- Program 03: UPPER and LOWER
-- Topic: String Functions
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To clean, combine and search text.

-- Syntax:
-- CONCAT(a,b)  LENGTH(s)  CHAR_LENGTH(s)  UPPER(s)  LOWER(s)
-- SUBSTRING(s,start,len)  LEFT(s,n)  RIGHT(s,n)
-- TRIM(s)  LTRIM(s)  RTRIM(s)  REPLACE(s,from,to)  REVERSE(s)
-- INSTR(s,sub)  LOCATE(sub,s[,start])

-- Query:
SELECT UPPER(employee_name) AS upper_name, LOWER(city) AS lower_city FROM employees WHERE employee_id=3;

-- Expected Output:
-- upper_name  | lower_city
-- ------------+-----------
-- KAMAL BASHA | anantapur
--

-- Explanation:
-- Changes case in the result only.

-- ==================================================
-- Program 04: SUBSTRING, LEFT, RIGHT
-- Topic: String Functions
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To clean, combine and search text.

-- Syntax:
-- CONCAT(a,b)  LENGTH(s)  CHAR_LENGTH(s)  UPPER(s)  LOWER(s)
-- SUBSTRING(s,start,len)  LEFT(s,n)  RIGHT(s,n)
-- TRIM(s)  LTRIM(s)  RTRIM(s)  REPLACE(s,from,to)  REVERSE(s)
-- INSTR(s,sub)  LOCATE(sub,s[,start])

-- Query:
SELECT SUBSTRING('DATABASE',5,4) AS sub, LEFT('DATABASE',4) AS left4, RIGHT('DATABASE',4) AS right4;

-- Expected Output:
-- sub  | left4 | right4
-- -----+-------+-------
-- BASE | DATA  | BASE
--

-- Explanation:
-- Cuts pieces of a string.

-- ==================================================
-- Program 05: TRIM, LTRIM, RTRIM
-- Topic: String Functions
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To clean, combine and search text.

-- Syntax:
-- CONCAT(a,b)  LENGTH(s)  CHAR_LENGTH(s)  UPPER(s)  LOWER(s)
-- SUBSTRING(s,start,len)  LEFT(s,n)  RIGHT(s,n)
-- TRIM(s)  LTRIM(s)  RTRIM(s)  REPLACE(s,from,to)  REVERSE(s)
-- INSTR(s,sub)  LOCATE(sub,s[,start])

-- Query:
SELECT CONCAT('[',TRIM('  sql  '),']') AS both_sides, CONCAT('[',LTRIM('  sql  '),']') AS left_side, CONCAT('[',RTRIM('  sql  '),']') AS right_side;

-- Expected Output:
-- both_sides | left_side | right_side
-- -----------+-----------+-----------
-- [sql]      | [sql  ]   | [  sql]
--

-- Explanation:
-- Brackets make the spaces visible.

-- ==================================================
-- Program 06: REPLACE and REVERSE
-- Topic: String Functions
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To clean, combine and search text.

-- Syntax:
-- CONCAT(a,b)  LENGTH(s)  CHAR_LENGTH(s)  UPPER(s)  LOWER(s)
-- SUBSTRING(s,start,len)  LEFT(s,n)  RIGHT(s,n)
-- TRIM(s)  LTRIM(s)  RTRIM(s)  REPLACE(s,from,to)  REVERSE(s)
-- INSTR(s,sub)  LOCATE(sub,s[,start])

-- Query:
SELECT REPLACE('2025-01-31','-','/') AS replaced, REVERSE('stressed') AS reversed;

-- Expected Output:
-- replaced   | reversed
-- -----------+---------
-- 2025/01/31 | desserts
--

-- Explanation:
-- Substitutes text; reverses text.

-- ==================================================
-- Program 07: INSTR and LOCATE
-- Topic: String Functions
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To clean, combine and search text.

-- Syntax:
-- CONCAT(a,b)  LENGTH(s)  CHAR_LENGTH(s)  UPPER(s)  LOWER(s)
-- SUBSTRING(s,start,len)  LEFT(s,n)  RIGHT(s,n)
-- TRIM(s)  LTRIM(s)  RTRIM(s)  REPLACE(s,from,to)  REVERSE(s)
-- INSTR(s,sub)  LOCATE(sub,s[,start])

-- Query:
SELECT INSTR('kamal@example.com','@') AS instr_at, LOCATE('a','banana') AS first_a, LOCATE('a','banana',3) AS next_a;

-- Expected Output:
-- instr_at | first_a | next_a
-- ---------+---------+-------
-- 6        | 2       | 4
--

-- Explanation:
-- Returns the position, or 0 when not found.

-- ==================================================
-- Program 08: Extract the email user name
-- Topic: String Functions
-- Difficulty: Beginner
-- ==================================================

-- Purpose:
-- To clean, combine and search text.

-- Syntax:
-- CONCAT(a,b)  LENGTH(s)  CHAR_LENGTH(s)  UPPER(s)  LOWER(s)
-- SUBSTRING(s,start,len)  LEFT(s,n)  RIGHT(s,n)
-- TRIM(s)  LTRIM(s)  RTRIM(s)  REPLACE(s,from,to)  REVERSE(s)
-- INSTR(s,sub)  LOCATE(sub,s[,start])

-- Query:
SELECT employee_name, SUBSTRING(email,1,INSTR(email,'@')-1) AS user_name FROM employees WHERE department_id=2 ORDER BY employee_id;

-- Expected Output:
-- employee_name | user_name
-- --------------+----------
-- Kamal Basha   | kamal
-- Priya Nair    | priya
-- Divya Menon   | divya
--

-- Explanation:
-- Combines two functions. `SUBSTRING_INDEX(email,'@',1)` is a MySQL shortcut.
