-- EXPLAIN, Query Plans, Query and Index Optimisation  (14_Advanced_SQL)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 20: Non-sargable versus sargable
-- Topic: EXPLAIN, Query Plans, Query and Index Optimisation
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Slow queries hurt users and servers.

-- Syntax:
-- EXPLAIN SELECT ...;
-- EXPLAIN ANALYZE SELECT ...;   -- MySQL 8.0.18+, actually runs the query

-- Query:
DROP TABLE IF EXISTS demo_ev;
CREATE TABLE demo_ev (id INT AUTO_INCREMENT PRIMARY KEY, event_date DATE NOT NULL, note VARCHAR(20), KEY idx_date (event_date));
INSERT INTO demo_ev (event_date, note) WITH RECURSIVE n AS (SELECT 0 AS x UNION ALL SELECT x+1 FROM n WHERE x<999) SELECT DATE_ADD('2022-01-01', INTERVAL x DAY), 'e' FROM n;
ANALYZE TABLE demo_ev;
EXPLAIN SELECT * FROM demo_ev WHERE YEAR(event_date)=2024 AND MONTH(event_date)=1;
EXPLAIN SELECT * FROM demo_ev WHERE event_date>='2024-01-01' AND event_date<'2024-02-01';

-- Expected Output:
-- Table               | Op      | Msg_type | Msg_text
-- --------------------+---------+----------+---------
-- sql_journey.demo_ev | analyze | status   | OK
--
-- id | select_type | table   | partitions | type | possible_keys | key  | key_len | ref  | rows | filtered | Extra
-- ---+-------------+---------+------------+------+---------------+------+---------+------+------+----------+------------
-- 1  | SIMPLE      | demo_ev | NULL       | ALL  | NULL          | NULL | NULL    | NULL | 1000 | 100.0    | Using where
--
-- id | select_type | table   | partitions | type  | possible_keys | key      | key_len | ref  | rows | filtered | Extra
-- ---+-------------+---------+------------+-------+---------------+----------+---------+------+------+----------+----------------------
-- 1  | SIMPLE      | demo_ev | NULL       | range | idx_date      | idx_date | 3       | NULL | 31   | 100.0    | Using index condition
--

-- Explanation:
-- The range version uses `idx_date`; wrapping the column in functions forces a scan.

-- ==================================================
-- Program 21: EXPLAIN ANALYZE
-- Topic: EXPLAIN, Query Plans, Query and Index Optimisation
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Slow queries hurt users and servers.

-- Syntax:
-- EXPLAIN SELECT ...;
-- EXPLAIN ANALYZE SELECT ...;   -- MySQL 8.0.18+, actually runs the query

-- Query:
EXPLAIN ANALYZE SELECT COUNT(*) FROM demo_ev WHERE event_date>='2024-01-01' AND event_date<'2024-02-01';

-- Sample output (varies by run time):
-- EXPLAIN
-- --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- -> Aggregate: count(0)  (cost=9.57 rows=1) (actual time=0.0191..0.0191 rows=1 loops=1)     -> Filter: ((demo_ev.event_date >= DATE'2024-01-01') and (demo_ev.event_date < DATE'2024-02-01'))  (cost=6.47 rows=31) (actual time=0.0107..0.0156 rows=31 loops=1)         -> Covering index range scan on demo_ev using idx_date over ('2024-01-01' <= event_date < '2024-02-01')  (cost=6.47 rows=31) (actual time=0.00921..0.0116 rows=31 loops=1)
--

-- Explanation:
-- Shows real timings, which differ on every machine. (Run the previous program first.)

-- ==================================================
-- Program 22: Keyset pagination
-- Topic: EXPLAIN, Query Plans, Query and Index Optimisation
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Slow queries hurt users and servers.

-- Syntax:
-- EXPLAIN SELECT ...;
-- EXPLAIN ANALYZE SELECT ...;   -- MySQL 8.0.18+, actually runs the query

-- Query:
SELECT id, event_date FROM demo_ev WHERE id > 500 ORDER BY id LIMIT 3;
DROP TABLE demo_ev;

-- Expected Output:
-- id  | event_date
-- ----+-----------
-- 501 | 2023-05-16
-- 502 | 2023-05-17
-- 503 | 2023-05-18
--

-- Explanation:
-- Seeks directly to the next page instead of skipping rows.
