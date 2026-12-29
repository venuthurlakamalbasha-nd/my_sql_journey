-- Example queries: Database Design interview questions
USE sql_journey;

-- ==================================================
-- Question 55: How is many-to-many implemented?
-- Topic: Database Design
-- Difficulty: Interview
-- ==================================================
-- Purpose: illustrate the answer: With a junction table.
-- Syntax: see the query below.

-- Query:
SELECT COUNT(*) AS links FROM enrollments;

-- Expected Output:
-- links
-- -----
-- 12

-- Explanation:
-- It holds two foreign keys.
