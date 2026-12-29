-- DCL: GRANT and REVOKE  (03_SQL_Commands)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 12: Create a read-only user
-- Topic: DCL: GRANT and REVOKE
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- Each user or application should have only the access it needs (least privilege).

-- Syntax:
-- CREATE USER 'name'@'host' IDENTIFIED BY 'password';
-- GRANT SELECT, INSERT ON db.table TO 'name'@'host';
-- REVOKE INSERT ON db.table FROM 'name'@'host';
-- DROP USER 'name'@'host';

-- Query:
DROP USER IF EXISTS 'report_demo'@'localhost';
CREATE USER 'report_demo'@'localhost' IDENTIFIED BY 'Demo#Pass2025';
GRANT SELECT ON sql_journey.* TO 'report_demo'@'localhost';
-- unordered
SHOW GRANTS FOR 'report_demo'@'localhost';

-- Expected Output:
-- Grants for report_demo@localhost
-- ------------------------------------------------------------
-- GRANT USAGE ON *.* TO `report_demo`@`localhost`
-- GRANT SELECT ON `sql_journey`.* TO `report_demo`@`localhost`
--

-- Explanation:
-- `USAGE` means "can log in"; the second line grants read access.

-- ==================================================
-- Program 13: Grant one more privilege
-- Topic: DCL: GRANT and REVOKE
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- Each user or application should have only the access it needs (least privilege).

-- Syntax:
-- CREATE USER 'name'@'host' IDENTIFIED BY 'password';
-- GRANT SELECT, INSERT ON db.table TO 'name'@'host';
-- REVOKE INSERT ON db.table FROM 'name'@'host';
-- DROP USER 'name'@'host';

-- Query:
GRANT INSERT ON sql_journey.orders TO 'report_demo'@'localhost';
-- unordered
SHOW GRANTS FOR 'report_demo'@'localhost';

-- Expected Output:
-- Grants for report_demo@localhost
-- -------------------------------------------------------------------
-- GRANT USAGE ON *.* TO `report_demo`@`localhost`
-- GRANT SELECT ON `sql_journey`.* TO `report_demo`@`localhost`
-- GRANT INSERT ON `sql_journey`.`orders` TO `report_demo`@`localhost`
--

-- Explanation:
-- A table-level privilege is added. (Run the previous program first.)

-- ==================================================
-- Program 14: REVOKE and clean up
-- Topic: DCL: GRANT and REVOKE
-- Difficulty: Intermediate
-- ==================================================

-- Purpose:
-- Each user or application should have only the access it needs (least privilege).

-- Syntax:
-- CREATE USER 'name'@'host' IDENTIFIED BY 'password';
-- GRANT SELECT, INSERT ON db.table TO 'name'@'host';
-- REVOKE INSERT ON db.table FROM 'name'@'host';
-- DROP USER 'name'@'host';

-- Query:
REVOKE INSERT ON sql_journey.orders FROM 'report_demo'@'localhost';
-- unordered
SHOW GRANTS FOR 'report_demo'@'localhost';
DROP USER 'report_demo'@'localhost';

-- Expected Output:
-- Grants for report_demo@localhost
-- ------------------------------------------------------------
-- GRANT USAGE ON *.* TO `report_demo`@`localhost`
-- GRANT SELECT ON `sql_journey`.* TO `report_demo`@`localhost`
--

-- Explanation:
-- The insert right is removed, then the demo user is dropped.
