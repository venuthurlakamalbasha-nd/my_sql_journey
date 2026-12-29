# Banking Database Analysis

## Introduction and business problem
A bank wants account details, money movement, branch totals and monthly patterns. All data is invented.

## How to run
1. Run [01_schema_and_data.sql](01_schema_and_data.sql) (creates the `proj_bank` database).
2. Run [02_analysis_queries.sql](02_analysis_queries.sql).

## Design note
Balances are **derived** (opening balance plus deposits minus withdrawals), so they cannot drift from the transaction log. A production system would use stricter ledger design and controls.

## ER diagram
```mermaid
erDiagram
    branches ||--o{ accounts : holds
    customers ||--o{ accounts : owns
    accounts ||--o{ transactions : records
```

## Database schema
**accounts**

| column | type | key | nullable |
|---|---|---|---|
| account_id | int | PRI | NO |
| customer_id | int | MUL | NO |
| branch_id | int | MUL | NO |
| account_type | varchar(10) |  | NO |
| opening_balance | decimal(12,2) |  | NO |

**branches**

| column | type | key | nullable |
|---|---|---|---|
| branch_id | int | PRI | NO |
| branch_name | varchar(40) |  | NO |
| city | varchar(30) |  | NO |

**customers**

| column | type | key | nullable |
|---|---|---|---|
| customer_id | int | PRI | NO |
| customer_name | varchar(50) |  | NO |
| city | varchar(30) |  | NO |

**transactions**

| column | type | key | nullable |
|---|---|---|---|
| transaction_id | int | PRI | NO |
| account_id | int | MUL | NO |
| txn_date | date |  | NO |
| txn_type | varchar(10) |  | NO |
| amount | decimal(12,2) |  | NO |

## CREATE TABLE statements
The INSERT statements are in [01_schema_and_data.sql](01_schema_and_data.sql).

```sql
CREATE TABLE branches (branch_id INT PRIMARY KEY, branch_name VARCHAR(40) NOT NULL, city VARCHAR(30) NOT NULL);

CREATE TABLE customers (customer_id INT PRIMARY KEY, customer_name VARCHAR(50) NOT NULL, city VARCHAR(30) NOT NULL);

CREATE TABLE accounts (account_id INT PRIMARY KEY, customer_id INT NOT NULL, branch_id INT NOT NULL, account_type VARCHAR(10) NOT NULL CHECK (account_type IN ('Savings','Current')),
  opening_balance DECIMAL(12,2) NOT NULL CHECK (opening_balance >= 0), FOREIGN KEY (customer_id) REFERENCES customers(customer_id), FOREIGN KEY (branch_id) REFERENCES branches(branch_id));

CREATE TABLE transactions (transaction_id INT PRIMARY KEY, account_id INT NOT NULL, txn_date DATE NOT NULL, txn_type VARCHAR(10) NOT NULL CHECK (txn_type IN ('Deposit','Withdrawal')),
  amount DECIMAL(12,2) NOT NULL CHECK (amount > 0), KEY idx_account_date (account_id, txn_date), FOREIGN KEY (account_id) REFERENCES accounts(account_id));
```

## Sample data
**accounts**

| account_id | customer_id | branch_id | account_type | opening_balance |
|---|---|---|---|---|
| 9001 | 1 | 1 | Savings | 25000.00 |
| 9002 | 1 | 1 | Current | 100000.00 |
| 9003 | 2 | 2 | Savings | 15000.00 |
| 9004 | 3 | 3 | Savings | 40000.00 |
| 9005 | 4 | 1 | Savings | 8000.00 |
| 9006 | 5 | 2 | Current | 60000.00 |

**branches**

| branch_id | branch_name | city |
|---|---|---|
| 1 | MG Road | Bengaluru |
| 2 | Andheri | Mumbai |
| 3 | T Nagar | Chennai |

**customers**

| customer_id | customer_name | city |
|---|---|---|
| 1 | Gita | Bengaluru |
| 2 | Hari | Mumbai |
| 3 | Isha | Chennai |
| 4 | John | Bengaluru |
| 5 | Kiran | Mumbai |

**transactions**

| transaction_id | account_id | txn_date | txn_type | amount |
|---|---|---|---|---|
| 1 | 9001 | 2025-01-03 | Deposit | 10000.00 |
| 2 | 9001 | 2025-01-20 | Withdrawal | 4000.00 |
| 3 | 9002 | 2025-01-25 | Deposit | 50000.00 |
| 4 | 9003 | 2025-02-02 | Withdrawal | 5000.00 |
| 5 | 9004 | 2025-02-14 | Deposit | 12000.00 |
| 6 | 9005 | 2025-02-20 | Withdrawal | 3000.00 |
| 7 | 9006 | 2025-03-01 | Withdrawal | 20000.00 |
| 8 | 9001 | 2025-03-05 | Deposit | 7000.00 |
| 9 | 9003 | 2025-03-18 | Deposit | 9000.00 |
| 10 | 9002 | 2025-03-28 | Withdrawal | 30000.00 |
| 11 | 9004 | 2025-04-02 | Withdrawal | 8000.00 |
| 12 | 9005 | 2025-04-15 | Deposit | 2000.00 |

*13 rows in total; first 12 shown.*

## Queries, outputs and explanations
### 1. Customer account details

```sql
SELECT c.customer_name, a.account_id, a.account_type, b.branch_name, a.opening_balance FROM customers c JOIN accounts a USING(customer_id) JOIN branches b USING(branch_id) ORDER BY c.customer_id, a.account_id;
```

| customer_name | account_id | account_type | branch_name | opening_balance |
|---|---|---|---|---|
| Gita | 9001 | Savings | MG Road | 25000.00 |
| Gita | 9002 | Current | MG Road | 100000.00 |
| Hari | 9003 | Savings | Andheri | 15000.00 |
| Isha | 9004 | Savings | T Nagar | 40000.00 |
| John | 9005 | Savings | MG Road | 8000.00 |
| Kiran | 9006 | Current | Andheri | 60000.00 |

One row per account.

### 2. Deposit and withdrawal analysis

```sql
SELECT txn_type, COUNT(*) AS transactions_count, SUM(amount) AS total_amount, ROUND(AVG(amount),2) AS average_amount FROM transactions GROUP BY txn_type ORDER BY txn_type;
```

| txn_type | transactions_count | total_amount | average_amount |
|---|---|---|---|
| Deposit | 7 | 105000.00 | 15000.00 |
| Withdrawal | 6 | 70000.00 | 11666.67 |

Compares money in and out.

### 3. Transaction history with running balance

```sql
SELECT t.txn_date, t.txn_type, t.amount, a.opening_balance + SUM(CASE WHEN t.txn_type='Deposit' THEN t.amount ELSE -t.amount END) OVER (ORDER BY t.txn_date, t.transaction_id) AS balance_after FROM transactions t JOIN accounts a USING(account_id) WHERE t.account_id=9001 ORDER BY t.txn_date, t.transaction_id;
```

| txn_date | txn_type | amount | balance_after |
|---|---|---|---|
| 2025-01-03 | Deposit | 10000.00 | 35000.00 |
| 2025-01-20 | Withdrawal | 4000.00 | 31000.00 |
| 2025-03-05 | Deposit | 7000.00 | 38000.00 |

A window sum builds the statement.

### 4. Branch-wise account count

```sql
SELECT b.branch_name, COUNT(a.account_id) AS accounts_count FROM branches b LEFT JOIN accounts a USING(branch_id) GROUP BY b.branch_id, b.branch_name ORDER BY accounts_count DESC, b.branch_name;
```

| branch_name | accounts_count |
|---|---|
| MG Road | 3 |
| Andheri | 2 |
| T Nagar | 1 |

Accounts held at each branch.

### 5. Highest account balance

```sql
WITH bal AS (SELECT a.account_id, a.customer_id, a.branch_id, a.opening_balance + COALESCE(SUM(CASE WHEN t.txn_type='Deposit' THEN t.amount ELSE -t.amount END),0) AS balance
FROM accounts a LEFT JOIN transactions t USING(account_id) GROUP BY a.account_id, a.customer_id, a.branch_id, a.opening_balance) SELECT c.customer_name, bal.account_id, bal.balance FROM bal JOIN customers c USING(customer_id) ORDER BY bal.balance DESC LIMIT 1;
```

| customer_name | account_id | balance |
|---|---|---|
| Gita | 9002 | 120000.00 |

Balance = opening balance + deposits - withdrawals.

### 6. Branch-wise total balance

```sql
WITH bal AS (SELECT a.account_id, a.customer_id, a.branch_id, a.opening_balance + COALESCE(SUM(CASE WHEN t.txn_type='Deposit' THEN t.amount ELSE -t.amount END),0) AS balance
FROM accounts a LEFT JOIN transactions t USING(account_id) GROUP BY a.account_id, a.customer_id, a.branch_id, a.opening_balance) SELECT b.branch_name, SUM(bal.balance) AS total_balance FROM bal JOIN branches b USING(branch_id) GROUP BY b.branch_id, b.branch_name ORDER BY total_balance DESC;
```

| branch_name | total_balance |
|---|---|
| MG Road | 165000.00 |
| Andheri | 74000.00 |
| T Nagar | 44000.00 |

Money held per branch.

### 7. Monthly transaction analysis

```sql
SELECT DATE_FORMAT(txn_date,'%Y-%m') AS txn_month, COUNT(*) AS n, SUM(CASE WHEN txn_type='Deposit' THEN amount ELSE 0 END) AS deposits, SUM(CASE WHEN txn_type='Withdrawal' THEN amount ELSE 0 END) AS withdrawals, SUM(CASE WHEN txn_type='Deposit' THEN amount ELSE -amount END) AS net_flow FROM transactions GROUP BY txn_month ORDER BY txn_month;
```

| txn_month | n | deposits | withdrawals | net_flow |
|---|---|---|---|---|
| 2025-01 | 3 | 60000.00 | 4000.00 | 56000.00 |
| 2025-02 | 3 | 12000.00 | 8000.00 | 4000.00 |
| 2025-03 | 4 | 16000.00 | 50000.00 | -34000.00 |
| 2025-04 | 3 | 17000.00 | 8000.00 | 9000.00 |

Net flow per month.

## Business insights
- Deposits total 105,000 against 70,000 withdrawals.
- MG Road holds half of the accounts and the largest total balance (165,000).
- March 2025 was the only month with negative net flow (-34,000), driven mainly by two large withdrawals.
- The highest balance is account 9002 (120,000).

[← All projects](../README.md)
