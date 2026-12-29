-- ==================================================
-- Sample database: orders + order_items
-- Database: sql_journey   (MySQL 8.0)
-- Run AFTER customers.sql and products.sql.
-- Safe to re-run: it drops and recreates only its own tables.
-- ==================================================
CREATE DATABASE IF NOT EXISTS sql_journey;
USE sql_journey;
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE orders (
    order_id    INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date  DATE NOT NULL,
    status      VARCHAR(20) NOT NULL DEFAULT 'Pending'
                CHECK (status IN ('Pending','Delivered','Cancelled')),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id      INT NOT NULL,
    product_id    INT NOT NULL,
    quantity      INT NOT NULL CHECK (quantity > 0),
    unit_price    DECIMAL(10,2) NOT NULL,
    UNIQUE (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO orders VALUES
(1001,1,'2025-01-12','Delivered'),(1002,2,'2025-01-25','Delivered'),
(1003,3,'2025-02-03','Delivered'),(1004,1,'2025-02-18','Delivered'),
(1005,4,'2025-03-07','Cancelled'),(1006,5,'2025-03-15','Delivered'),
(1007,2,'2025-04-02','Delivered'),(1008,6,'2025-04-22','Delivered'),
(1009,1,'2025-05-09','Delivered'),(1010,7,'2025-05-30','Pending'),
(1011,5,'2025-06-14','Delivered'),(1012,3,'2025-06-27','Pending');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1001,101,1,55000),(1001,102,2,600),
(1002,104,4,7500),
(1003,106,50,80),(1003,107,10,150),
(1004,103,5,1200),
(1005,105,1,12000),
(1006,101,2,54000),
(1007,102,10,550),(1007,103,4,1150),
(1008,105,2,12000),(1008,104,2,7500),
(1009,101,1,55000),
(1010,106,100,75),
(1011,104,1,7500),(1011,102,3,600),
(1012,107,20,140);
