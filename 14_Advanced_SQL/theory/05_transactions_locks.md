# Transactions, ACID, Isolation Levels, Locks and Deadlocks

**Level:** Advanced  |  **Folder:** `14_Advanced_SQL`  |  [Examples](../examples/05_transactions_locks.sql) · [Practice](../practice_queries/05_transactions_locks.sql)

## 1. Introduction and definition

**ACID:** Atomicity (all or nothing), Consistency (rules stay true), Isolation (concurrent work does not interfere improperly), Durability (committed data survives crashes).

## 2. Why do we use it?

Many users change data at once.

## 3. Real-world use

Banking, seat booking.

## 4. Syntax

```sql
SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
START TRANSACTION;
SELECT ... FOR UPDATE;   -- or FOR SHARE
COMMIT;
```

## 5. Syntax explained

InnoDB's default level is REPEATABLE READ (PostgreSQL and SQL Server default to READ COMMITTED).

## Key comparisons and diagrams

| Level | Dirty read | Non-repeatable read | Phantom |
|---|---|---|---|
| READ UNCOMMITTED | possible | possible | possible |
| READ COMMITTED | no | possible | possible |
| REPEATABLE READ | no | no | possible by the standard; InnoDB prevents most with snapshots and next-key locks |
| SERIALIZABLE | no | no | no |

**Deadlock:** two transactions each hold a lock the other needs. InnoDB detects it and rolls one back with error 1213. See [deadlock_two_sessions.sql](../examples/deadlock_two_sessions.sql).

**Avoid deadlocks:** lock rows in the same order, keep transactions short, index the columns you update by, and retry on error 1213.

## 6. Sample tables

The examples below create any table they need, so no sample table is required.

## 7. Examples, output and explanation

### Program 17: Check and set the isolation level

```sql
SELECT @@transaction_isolation AS before_change;
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
SELECT @@transaction_isolation AS after_change;
SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
```

**Expected output:**

| before_change |
|---|
| REPEATABLE-READ |

| after_change |
|---|
| READ-COMMITTED |

**Explanation:** Changes apply to this session only.

### Program 18: Atomic transfer with a row lock

```sql
DROP TABLE IF EXISTS demo_acct;
CREATE TABLE demo_acct (id INT PRIMARY KEY, balance INT NOT NULL CHECK (balance>=0));
INSERT INTO demo_acct VALUES (1,500),(2,100);
START TRANSACTION;
SELECT balance FROM demo_acct WHERE id=1 FOR UPDATE;
UPDATE demo_acct SET balance=balance-300 WHERE id=1;
UPDATE demo_acct SET balance=balance+300 WHERE id=2;
COMMIT;
SELECT * FROM demo_acct ORDER BY id;
```

**Expected output:**

| balance |
|---|
| 500 |

| id | balance |
|---|---|
| 1 | 200 |
| 2 | 400 |

**Explanation:** `FOR UPDATE` blocks other writers until commit.

### Program 19: Consistency: a failed step is rolled back

```sql
START TRANSACTION;
UPDATE demo_acct SET balance=balance+1000 WHERE id=1;
ROLLBACK;
SELECT * FROM demo_acct ORDER BY id;
DROP TABLE demo_acct;
```

**Expected output:**

| id | balance |
|---|---|
| 1 | 200 |
| 2 | 400 |

**Explanation:** Balances are unchanged. (Run the previous program first.)

## 8. Common mistakes

- Waiting for user input inside a transaction.

## 9. Interview questions

**Q. What is a dirty read?**  
Reading another transaction's uncommitted change.

**Q. Optimistic vs pessimistic locking?**  
Optimistic checks a version number at update time; pessimistic locks first.

## 10. Practice problems

1. Show the lock wait timeout setting.


Solutions: [practice_queries/05_transactions_locks.sql](../practice_queries/05_transactions_locks.sql)
