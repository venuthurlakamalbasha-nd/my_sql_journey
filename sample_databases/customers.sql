-- ==================================================
-- Sample database: customers
-- Database: sql_journey   (MySQL 8.0)
-- Run before orders.sql.
-- Safe to re-run: it drops and recreates only its own tables.
-- ==================================================
CREATE DATABASE IF NOT EXISTS sql_journey;
USE sql_journey;
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS customers;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE customers (
    customer_id   INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    email         VARCHAR(80) UNIQUE,          -- NULL allowed
    city          VARCHAR(50) NOT NULL,
    signup_date   DATE NOT NULL
);

INSERT INTO customers VALUES
(1, 'Asha Traders',  'asha@example.com',   'Bengaluru', '2024-11-02'),
(2, 'Bharat Stores', 'bharat@example.com', 'Mumbai',    '2024-12-15'),
(3, 'Chitra Mart',   NULL,                 'Chennai',   '2025-01-05'),
(4, 'Deepak Jain',   'deepak@example.com', 'Delhi',     '2025-01-20'),
(5, 'Esha Retail',   'esha@example.com',   'Bengaluru', '2025-02-11'),
(6, 'Ganesh Rao',    'ganesh@example.com', 'Hyderabad', '2025-03-03'),
(7, 'Harini S',      NULL,                 'Chennai',   '2025-03-28'),
(8, 'Imran Khan',    'imran@example.com',  'Pune',      '2025-04-10');  -- never ordered
