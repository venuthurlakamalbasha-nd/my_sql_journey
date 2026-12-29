-- ==================================================
-- Sample database: departments
-- Database: sql_journey   (MySQL 8.0)
-- Run FIRST.
-- Safe to re-run: it drops and recreates only its own tables.
-- ==================================================
CREATE DATABASE IF NOT EXISTS sql_journey;
USE sql_journey;
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS departments;
SET FOREIGN_KEY_CHECKS = 1;

-- One row per company department
CREATE TABLE departments (
    department_id   INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    location        VARCHAR(50) NOT NULL
);

INSERT INTO departments (department_id, department_name, location) VALUES
(1, 'Engineering', 'Bengaluru'),
(2, 'Data Analytics', 'Hyderabad'),
(3, 'Sales', 'Mumbai'),
(4, 'Human Resources', 'Chennai'),
(5, 'Legal', 'Delhi');   -- has no employees (useful for LEFT JOIN / NOT EXISTS)
