-- ==================================================
-- Project: E-Commerce Sales Analysis
-- Creates database proj_ecommerce, tables, constraints and sample data
-- ==================================================
CREATE DATABASE IF NOT EXISTS proj_ecommerce;
USE proj_ecommerce;
DROP TABLE IF EXISTS payments, order_details, orders, products, customers;
CREATE TABLE customers (customer_id INT PRIMARY KEY, customer_name VARCHAR(50) NOT NULL, city VARCHAR(30) NOT NULL);
CREATE TABLE products (product_id INT PRIMARY KEY, product_name VARCHAR(50) NOT NULL, category VARCHAR(30) NOT NULL, price INT NOT NULL CHECK (price > 0));
CREATE TABLE orders (order_id INT PRIMARY KEY, customer_id INT NOT NULL, order_date DATE NOT NULL, status VARCHAR(12) NOT NULL CHECK (status IN ('Completed','Cancelled')),
  KEY idx_order_date (order_date), FOREIGN KEY (customer_id) REFERENCES customers(customer_id));
CREATE TABLE order_details (order_id INT, product_id INT, quantity INT NOT NULL CHECK (quantity > 0), unit_price INT NOT NULL,
  PRIMARY KEY (order_id, product_id), FOREIGN KEY (order_id) REFERENCES orders(order_id), FOREIGN KEY (product_id) REFERENCES products(product_id));
CREATE TABLE payments (payment_id INT PRIMARY KEY, order_id INT NOT NULL, paid_on DATE NOT NULL, method VARCHAR(10) NOT NULL, amount INT NOT NULL CHECK (amount > 0),
  FOREIGN KEY (order_id) REFERENCES orders(order_id));
INSERT INTO customers VALUES (1,'Aditi','Bengaluru'),(2,'Bilal','Mumbai'),(3,'Carol','Chennai'),(4,'Dev','Delhi'),(5,'Elina','Pune'),(6,'Feroz','Hyderabad');
INSERT INTO products VALUES (1,'Smartphone','Electronics',18000),(2,'Headphones','Electronics',2500),(3,'Running Shoes','Fashion',3000),(4,'T-Shirt','Fashion',600),(5,'Mixer Grinder','Home',4000),(6,'Water Bottle','Home',400);
INSERT INTO orders VALUES (501,1,'2025-01-05','Completed'),(502,2,'2025-01-18','Completed'),(503,3,'2025-02-02','Completed'),(504,1,'2025-02-20','Completed'),(505,4,'2025-02-25','Cancelled'),
(506,5,'2025-03-03','Completed'),(507,2,'2025-03-21','Completed'),(508,1,'2025-04-10','Completed'),(509,3,'2025-04-28','Completed'),(510,6,'2025-05-07','Completed'),(511,5,'2025-05-19','Completed'),(512,4,'2025-06-01','Completed');
INSERT INTO order_details VALUES (501,1,1,18000),(501,2,1,2500),(502,3,2,3000),(503,5,1,4000),(503,6,4,400),(504,4,5,600),(505,1,1,18000),(506,1,1,17500),
(507,2,2,2400),(507,4,2,600),(508,3,1,3000),(509,1,1,18000),(510,6,10,380),(511,5,2,3900),(512,4,3,600),(512,6,2,400);
INSERT INTO payments SELECT ROW_NUMBER() OVER (ORDER BY o.order_id), o.order_id, o.order_date, ELT(MOD(o.order_id,3)+1,'UPI','Card','NetBanking'), SUM(d.quantity*d.unit_price)
FROM orders o JOIN order_details d USING(order_id) WHERE o.status='Completed' AND o.order_id <> 512 GROUP BY o.order_id, o.order_date;
