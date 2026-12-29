-- Banking Database Analysis: analysis queries. Run 01_schema_and_data.sql first.
USE proj_bank;

-- ==================================================
-- Task 01: Customer account details
-- Topic: Banking Database Analysis
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: One row per account.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT c.customer_name, a.account_id, a.account_type, b.branch_name, a.opening_balance FROM customers c JOIN accounts a USING(customer_id) JOIN branches b USING(branch_id) ORDER BY c.customer_id, a.account_id;

-- Expected Output:
-- customer_name | account_id | account_type | branch_name | opening_balance
-- --------------+------------+--------------+-------------+----------------
-- Gita          | 9001       | Savings      | MG Road     | 25000.00
-- Gita          | 9002       | Current      | MG Road     | 100000.00
-- Hari          | 9003       | Savings      | Andheri     | 15000.00
-- Isha          | 9004       | Savings      | T Nagar     | 40000.00
-- John          | 9005       | Savings      | MG Road     | 8000.00
-- Kiran         | 9006       | Current      | Andheri     | 60000.00

-- Explanation:
-- One row per account.

-- ==================================================
-- Task 02: Deposit and withdrawal analysis
-- Topic: Banking Database Analysis
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Compares money in and out.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT txn_type, COUNT(*) AS transactions_count, SUM(amount) AS total_amount, ROUND(AVG(amount),2) AS average_amount FROM transactions GROUP BY txn_type ORDER BY txn_type;

-- Expected Output:
-- txn_type   | transactions_count | total_amount | average_amount
-- -----------+--------------------+--------------+---------------
-- Deposit    | 7                  | 105000.00    | 15000.00
-- Withdrawal | 6                  | 70000.00     | 11666.67

-- Explanation:
-- Compares money in and out.

-- ==================================================
-- Task 03: Transaction history with running balance
-- Topic: Banking Database Analysis
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: A window sum builds the statement.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT t.txn_date, t.txn_type, t.amount, a.opening_balance + SUM(CASE WHEN t.txn_type='Deposit' THEN t.amount ELSE -t.amount END) OVER (ORDER BY t.txn_date, t.transaction_id) AS balance_after FROM transactions t JOIN accounts a USING(account_id) WHERE t.account_id=9001 ORDER BY t.txn_date, t.transaction_id;

-- Expected Output:
-- txn_date   | txn_type   | amount   | balance_after
-- -----------+------------+----------+--------------
-- 2025-01-03 | Deposit    | 10000.00 | 35000.00
-- 2025-01-20 | Withdrawal | 4000.00  | 31000.00
-- 2025-03-05 | Deposit    | 7000.00  | 38000.00

-- Explanation:
-- A window sum builds the statement.

-- ==================================================
-- Task 04: Branch-wise account count
-- Topic: Banking Database Analysis
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Accounts held at each branch.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT b.branch_name, COUNT(a.account_id) AS accounts_count FROM branches b LEFT JOIN accounts a USING(branch_id) GROUP BY b.branch_id, b.branch_name ORDER BY accounts_count DESC, b.branch_name;

-- Expected Output:
-- branch_name | accounts_count
-- ------------+---------------
-- MG Road     | 3
-- Andheri     | 2
-- T Nagar     | 1

-- Explanation:
-- Accounts held at each branch.

-- ==================================================
-- Task 05: Highest account balance
-- Topic: Banking Database Analysis
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Balance = opening balance + deposits - withdrawals.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
WITH bal AS (SELECT a.account_id, a.customer_id, a.branch_id, a.opening_balance + COALESCE(SUM(CASE WHEN t.txn_type='Deposit' THEN t.amount ELSE -t.amount END),0) AS balance
FROM accounts a LEFT JOIN transactions t USING(account_id) GROUP BY a.account_id, a.customer_id, a.branch_id, a.opening_balance) SELECT c.customer_name, bal.account_id, bal.balance FROM bal JOIN customers c USING(customer_id) ORDER BY bal.balance DESC LIMIT 1;

-- Expected Output:
-- customer_name | account_id | balance
-- --------------+------------+----------
-- Gita          | 9002       | 120000.00

-- Explanation:
-- Balance = opening balance + deposits - withdrawals.

-- ==================================================
-- Task 06: Branch-wise total balance
-- Topic: Banking Database Analysis
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Money held per branch.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
WITH bal AS (SELECT a.account_id, a.customer_id, a.branch_id, a.opening_balance + COALESCE(SUM(CASE WHEN t.txn_type='Deposit' THEN t.amount ELSE -t.amount END),0) AS balance
FROM accounts a LEFT JOIN transactions t USING(account_id) GROUP BY a.account_id, a.customer_id, a.branch_id, a.opening_balance) SELECT b.branch_name, SUM(bal.balance) AS total_balance FROM bal JOIN branches b USING(branch_id) GROUP BY b.branch_id, b.branch_name ORDER BY total_balance DESC;

-- Expected Output:
-- branch_name | total_balance
-- ------------+--------------
-- MG Road     | 165000.00
-- Andheri     | 74000.00
-- T Nagar     | 44000.00

-- Explanation:
-- Money held per branch.

-- ==================================================
-- Task 07: Monthly transaction analysis
-- Topic: Banking Database Analysis
-- Difficulty: Intermediate to Advanced
-- ==================================================
-- Purpose: Net flow per month.
-- Syntax: SELECT ... FROM ... JOIN ... [WHERE] [GROUP BY] [ORDER BY];

-- Query:
SELECT DATE_FORMAT(txn_date,'%Y-%m') AS txn_month, COUNT(*) AS n, SUM(CASE WHEN txn_type='Deposit' THEN amount ELSE 0 END) AS deposits, SUM(CASE WHEN txn_type='Withdrawal' THEN amount ELSE 0 END) AS withdrawals, SUM(CASE WHEN txn_type='Deposit' THEN amount ELSE -amount END) AS net_flow FROM transactions GROUP BY txn_month ORDER BY txn_month;

-- Expected Output:
-- txn_month | n | deposits | withdrawals | net_flow
-- ----------+---+----------+-------------+----------
-- 2025-01   | 3 | 60000.00 | 4000.00     | 56000.00
-- 2025-02   | 3 | 12000.00 | 8000.00     | 4000.00
-- 2025-03   | 4 | 16000.00 | 50000.00    | -34000.00
-- 2025-04   | 3 | 17000.00 | 8000.00     | 9000.00

-- Explanation:
-- Net flow per month.
