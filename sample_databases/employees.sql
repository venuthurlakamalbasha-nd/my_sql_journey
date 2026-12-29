-- ==================================================
-- Sample database: employees
-- Database: sql_journey   (MySQL 8.0)
-- Run AFTER departments.sql.
-- Safe to re-run: it drops and recreates only its own tables.
-- ==================================================
CREATE DATABASE IF NOT EXISTS sql_journey;
USE sql_journey;
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS employees;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE employees (
    employee_id   INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    email         VARCHAR(80) NOT NULL UNIQUE,
    department_id INT NULL,
    manager_id    INT NULL,
    salary        DECIMAL(10,2) NOT NULL CHECK (salary > 0),
    hire_date     DATE NOT NULL,
    city          VARCHAR(50) NULL,
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

-- Managers are inserted before the people who report to them
INSERT INTO employees VALUES
(1,  'Anita Rao',     'anita@example.com',   1, NULL, 120000, '2019-03-15', 'Bengaluru'),
(2,  'Rahul Sharma',  'rahul@example.com',   1, 1,    85000,  '2021-07-01', 'Bengaluru'),
(3,  'Kamal Basha',   'kamal@example.com',   2, 1,    70000,  '2023-01-10', 'Anantapur'),
(4,  'Priya Nair',    'priya@example.com',   2, 3,    65000,  '2022-11-20', 'Hyderabad'),
(5,  'Vikram Singh',  'vikram@example.com',  3, 1,    90000,  '2020-05-25', 'Mumbai'),
(6,  'Sneha Iyer',    'sneha@example.com',   3, 5,    55000,  '2023-06-05', 'Chennai'),
(7,  'Arjun Reddy',   'arjun@example.com',   1, 2,    85000,  '2022-02-14', 'Hyderabad'),
(8,  'Meera Das',     'meera@example.com',   4, 1,    60000,  '2021-09-30', NULL),
(9,  'Farhan Ali',    'farhan@example.com',  3, 5,    55000,  '2024-01-08', 'Mumbai'),
(10, 'Divya Menon',   'divya@example.com',   2, 3,    72000,  '2024-03-18', 'Bengaluru'),
(11, 'Suresh Kumar',  'suresh@example.com',  1, 2,    78000,  '2023-08-21', 'Chennai'),
(12, 'Neha Gupta',    'neha@example.com',    NULL, 1, 50000,  '2024-07-01', 'Delhi');  -- no department yet
