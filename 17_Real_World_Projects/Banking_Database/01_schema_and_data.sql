-- ==================================================
-- Project: Banking Database Analysis
-- Creates database proj_bank, tables, constraints and sample data
-- ==================================================
CREATE DATABASE IF NOT EXISTS proj_bank;
USE proj_bank;
DROP TABLE IF EXISTS transactions, accounts, customers, branches;
CREATE TABLE branches (branch_id INT PRIMARY KEY, branch_name VARCHAR(40) NOT NULL, city VARCHAR(30) NOT NULL);
CREATE TABLE customers (customer_id INT PRIMARY KEY, customer_name VARCHAR(50) NOT NULL, city VARCHAR(30) NOT NULL);
-- All account numbers and balances are invented sample values
CREATE TABLE accounts (account_id INT PRIMARY KEY, customer_id INT NOT NULL, branch_id INT NOT NULL, account_type VARCHAR(10) NOT NULL CHECK (account_type IN ('Savings','Current')),
  opening_balance DECIMAL(12,2) NOT NULL CHECK (opening_balance >= 0), FOREIGN KEY (customer_id) REFERENCES customers(customer_id), FOREIGN KEY (branch_id) REFERENCES branches(branch_id));
CREATE TABLE transactions (transaction_id INT PRIMARY KEY, account_id INT NOT NULL, txn_date DATE NOT NULL, txn_type VARCHAR(10) NOT NULL CHECK (txn_type IN ('Deposit','Withdrawal')),
  amount DECIMAL(12,2) NOT NULL CHECK (amount > 0), KEY idx_account_date (account_id, txn_date), FOREIGN KEY (account_id) REFERENCES accounts(account_id));
INSERT INTO branches VALUES (1,'MG Road','Bengaluru'),(2,'Andheri','Mumbai'),(3,'T Nagar','Chennai');
INSERT INTO customers VALUES (1,'Gita','Bengaluru'),(2,'Hari','Mumbai'),(3,'Isha','Chennai'),(4,'John','Bengaluru'),(5,'Kiran','Mumbai');
INSERT INTO accounts VALUES (9001,1,1,'Savings',25000),(9002,1,1,'Current',100000),(9003,2,2,'Savings',15000),(9004,3,3,'Savings',40000),(9005,4,1,'Savings',8000),(9006,5,2,'Current',60000);
INSERT INTO transactions VALUES (1,9001,'2025-01-03','Deposit',10000),(2,9001,'2025-01-20','Withdrawal',4000),(3,9002,'2025-01-25','Deposit',50000),(4,9003,'2025-02-02','Withdrawal',5000),
(5,9004,'2025-02-14','Deposit',12000),(6,9005,'2025-02-20','Withdrawal',3000),(7,9006,'2025-03-01','Withdrawal',20000),(8,9001,'2025-03-05','Deposit',7000),(9,9003,'2025-03-18','Deposit',9000),
(10,9002,'2025-03-28','Withdrawal',30000),(11,9004,'2025-04-02','Withdrawal',8000),(12,9005,'2025-04-15','Deposit',2000),(13,9006,'2025-04-30','Deposit',15000);
