-- ==================================================
-- Sample database: products
-- Database: sql_journey   (MySQL 8.0)
-- Run before orders.sql.
-- Safe to re-run: it drops and recreates only its own tables.
-- ==================================================
CREATE DATABASE IF NOT EXISTS sql_journey;
USE sql_journey;
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS products;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE products (
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(60) NOT NULL,
    category     VARCHAR(30) NOT NULL,
    price        DECIMAL(10,2) NOT NULL CHECK (price > 0),
    stock        INT NOT NULL DEFAULT 0 CHECK (stock >= 0)
);

INSERT INTO products VALUES
(101, 'Laptop',     'Electronics', 55000, 15),
(102, 'Mouse',      'Electronics', 600,   200),
(103, 'Keyboard',   'Electronics', 1200,  120),
(104, 'Office Chair','Furniture',  7500,  30),
(105, 'Desk',       'Furniture',   12000, 10),
(106, 'Notebook',   'Stationery',  80,    500),
(107, 'Pen Pack',   'Stationery',  150,   0),
(108, 'Monitor',    'Electronics', 14000, 25);   -- never ordered
