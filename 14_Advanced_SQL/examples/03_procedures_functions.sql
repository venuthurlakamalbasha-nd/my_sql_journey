-- Stored Procedures and Stored Functions (MySQL)  (14_Advanced_SQL)
-- Run sample_databases/setup order first: see DATABASE_SETUP_GUIDE.md
USE sql_journey;
SET NAMES utf8mb4;

-- ==================================================
-- Program 09: Procedure with input
-- Topic: Stored Procedures and Stored Functions (MySQL)
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Reuse logic close to the data.

-- Syntax:
-- DELIMITER $$
-- CREATE PROCEDURE name(IN p INT, OUT q INT) BEGIN ... END $$
-- CREATE FUNCTION name(p INT) RETURNS INT DETERMINISTIC RETURN ...; $$
-- DELIMITER ;

-- Query:
DROP PROCEDURE IF EXISTS get_department_staff;
DELIMITER $$
CREATE PROCEDURE get_department_staff(IN p_dept INT)
BEGIN
    SELECT employee_name, salary FROM employees WHERE department_id = p_dept ORDER BY salary DESC, employee_id;
END $$
DELIMITER ;
CALL get_department_staff(2);

-- Expected Output:
-- employee_name | salary
-- --------------+---------
-- Divya Menon   | 72000.00
-- Kamal Basha   | 70000.00
-- Priya Nair    | 65000.00
--

-- Explanation:
-- The parameter filters the result.

-- ==================================================
-- Program 10: Procedure with OUT parameter
-- Topic: Stored Procedures and Stored Functions (MySQL)
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Reuse logic close to the data.

-- Syntax:
-- DELIMITER $$
-- CREATE PROCEDURE name(IN p INT, OUT q INT) BEGIN ... END $$
-- CREATE FUNCTION name(p INT) RETURNS INT DETERMINISTIC RETURN ...; $$
-- DELIMITER ;

-- Query:
DROP PROCEDURE IF EXISTS count_department_staff;
DELIMITER $$
CREATE PROCEDURE count_department_staff(IN p_dept INT, OUT p_count INT)
BEGIN
    SELECT COUNT(*) INTO p_count FROM employees WHERE department_id = p_dept;
END $$
DELIMITER ;
CALL count_department_staff(1, @n);
SELECT @n AS staff_count;

-- Expected Output:
-- staff_count
-- -----------
-- 4
--

-- Explanation:
-- The value comes back in a session variable.

-- ==================================================
-- Program 11: Stored function
-- Topic: Stored Procedures and Stored Functions (MySQL)
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Reuse logic close to the data.

-- Syntax:
-- DELIMITER $$
-- CREATE PROCEDURE name(IN p INT, OUT q INT) BEGIN ... END $$
-- CREATE FUNCTION name(p INT) RETURNS INT DETERMINISTIC RETURN ...; $$
-- DELIMITER ;

-- Query:
DROP FUNCTION IF EXISTS annual_salary;
CREATE FUNCTION annual_salary(monthly DECIMAL(10,2)) RETURNS DECIMAL(12,2) DETERMINISTIC RETURN monthly * 12;
SELECT employee_name, annual_salary(salary) AS yearly FROM employees WHERE department_id=2 ORDER BY employee_id;

-- Expected Output:
-- employee_name | yearly
-- --------------+----------
-- Kamal Basha   | 840000.00
-- Priya Nair    | 780000.00
-- Divya Menon   | 864000.00
--

-- Explanation:
-- Used like a built-in function.

-- ==================================================
-- Program 12: Error handling inside a procedure
-- Topic: Stored Procedures and Stored Functions (MySQL)
-- Difficulty: Advanced
-- ==================================================

-- Purpose:
-- Reuse logic close to the data.

-- Syntax:
-- DELIMITER $$
-- CREATE PROCEDURE name(IN p INT, OUT q INT) BEGIN ... END $$
-- CREATE FUNCTION name(p INT) RETURNS INT DETERMINISTIC RETURN ...; $$
-- DELIMITER ;

-- Query:
DROP PROCEDURE IF EXISTS safe_insert_dept;
DELIMITER $$
CREATE PROCEDURE safe_insert_dept(IN p_id INT, IN p_name VARCHAR(50))
BEGIN
    DECLARE EXIT HANDLER FOR 1062 SELECT 'Duplicate department' AS message;
    INSERT INTO departments VALUES (p_id, p_name, 'Pune');
    SELECT 'Inserted' AS message;
END $$
DELIMITER ;
CALL safe_insert_dept(1,'Engineering');
DROP PROCEDURE safe_insert_dept;

-- Expected Output:
-- message
-- --------------------
-- Duplicate department
--

-- Explanation:
-- Error 1062 is caught and turned into a message.
