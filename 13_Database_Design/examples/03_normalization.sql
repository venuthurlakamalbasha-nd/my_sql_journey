-- Normalisation: 1NF, 2NF, 3NF, BCNF and Denormalisation  (13_Database_Design)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;
SET SQL_SAFE_UPDATES = 0;  -- MySQL Workbench blocks some demo UPDATE/DELETE statements otherwise

-- ==================================================
-- Program 08: A badly designed table and its anomaly
-- Topic: Normalisation: 1NF, 2NF, 3NF, BCNF and Denormalisation
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To avoid insert, update and delete anomalies.

-- Syntax:
-- Split a table along its dependencies, then connect the parts with keys.

-- Query:
DROP TABLE IF EXISTS demo_flat;
CREATE TABLE demo_flat (order_id INT, item VARCHAR(20), customer VARCHAR(20), city VARCHAR(20), PRIMARY KEY (order_id, item));
INSERT INTO demo_flat VALUES (1,'Pen','Asha','Pune'),(1,'Book','Asha','Pune'),(2,'Pen','Asha','Pune');
UPDATE demo_flat SET city='Delhi' WHERE order_id=1;
SELECT DISTINCT customer, city FROM demo_flat ORDER BY city;

-- Expected Output:
-- customer | city
-- ---------+------
-- Asha     | Delhi
-- Asha     | Pune
--

-- Explanation:
-- One customer now has two cities: an update anomaly.

-- ==================================================
-- Program 09: Normalise into 3NF
-- Topic: Normalisation: 1NF, 2NF, 3NF, BCNF and Denormalisation
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To avoid insert, update and delete anomalies.

-- Syntax:
-- Split a table along its dependencies, then connect the parts with keys.

-- Query:
DROP TABLE IF EXISTS demo_line, demo_ord, demo_cust;
CREATE TABLE demo_cust (customer_id INT PRIMARY KEY, customer VARCHAR(20), city VARCHAR(20));
CREATE TABLE demo_ord (order_id INT PRIMARY KEY, customer_id INT, FOREIGN KEY (customer_id) REFERENCES demo_cust(customer_id));
CREATE TABLE demo_line (order_id INT, item VARCHAR(20), PRIMARY KEY (order_id,item), FOREIGN KEY (order_id) REFERENCES demo_ord(order_id));
INSERT INTO demo_cust VALUES (1,'Asha','Pune');
INSERT INTO demo_ord VALUES (1,1),(2,1);
INSERT INTO demo_line VALUES (1,'Pen'),(1,'Book'),(2,'Pen');
UPDATE demo_cust SET city='Delhi' WHERE customer_id=1;
SELECT l.order_id, l.item, c.customer, c.city FROM demo_line l JOIN demo_ord o USING(order_id) JOIN demo_cust c USING(customer_id) ORDER BY l.order_id, l.item;

-- Expected Output:
-- order_id | item | customer | city
-- ---------+------+----------+------
-- 1        | Book | Asha     | Delhi
-- 1        | Pen  | Asha     | Delhi
-- 2        | Pen  | Asha     | Delhi
--

-- Explanation:
-- The city is stored once, so it cannot disagree.

-- ==================================================
-- Program 10: Denormalised summary table
-- Topic: Normalisation: 1NF, 2NF, 3NF, BCNF and Denormalisation
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- To avoid insert, update and delete anomalies.

-- Syntax:
-- Split a table along its dependencies, then connect the parts with keys.

-- Query:
DROP TABLE IF EXISTS demo_summary;
CREATE TABLE demo_summary AS SELECT customer_id, COUNT(*) AS order_count FROM demo_ord GROUP BY customer_id;
SELECT * FROM demo_summary;
DROP TABLE demo_summary, demo_line, demo_ord, demo_cust, demo_flat;

-- Expected Output:
-- customer_id | order_count
-- ------------+------------
-- 1           | 2
--

-- Explanation:
-- Fast to read, but must be refreshed when orders change. (Run the previous programs first.)
