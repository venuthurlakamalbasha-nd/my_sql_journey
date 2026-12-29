# TCL: COMMIT, ROLLBACK, SAVEPOINT

**Level:** Intermediate  |  **Folder:** `03_SQL_Commands`  |  [Examples](../examples/05_tcl.sql) · [Practice](../practice_queries/05_tcl.sql)

## 1. Introduction and definition

**Transaction Control Language** groups statements so they all succeed or all fail.

## 2. Why do we use it?

A money transfer must never debit one account without crediting the other.

## 3. Real-world use

Payments, ticket booking, inventory updates.

## 4. Syntax

```sql
START TRANSACTION;
SAVEPOINT name;
ROLLBACK TO SAVEPOINT name;
COMMIT;   -- or ROLLBACK;
```

## 5. Syntax explained

MySQL runs in autocommit mode by default; `START TRANSACTION` pauses it until `COMMIT` or `ROLLBACK`. Needs a transactional engine (InnoDB).

## Key comparisons and diagrams

| COMMIT | ROLLBACK |
|---|---|
| makes changes permanent | discards changes |
| other sessions can see them | other sessions never see them |

## 6. Sample tables

The examples below create any table they need, so no sample table is required.

## 7. Examples, output and explanation

### Program 15: COMMIT

```sql
DROP TABLE IF EXISTS demo_wallet;
CREATE TABLE demo_wallet (owner VARCHAR(20) PRIMARY KEY, balance INT CHECK (balance >= 0));
INSERT INTO demo_wallet VALUES ('asha',1000),('ravi',500);
START TRANSACTION;
UPDATE demo_wallet SET balance = balance - 200 WHERE owner='asha';
UPDATE demo_wallet SET balance = balance + 200 WHERE owner='ravi';
COMMIT;
SELECT * FROM demo_wallet ORDER BY owner;
```

**Expected output:**

| owner | balance |
|---|---|
| asha | 800 |
| ravi | 700 |

**Explanation:** Both changes are saved together.

### Program 16: ROLLBACK

```sql
START TRANSACTION;
DELETE FROM demo_wallet;
ROLLBACK;
SELECT * FROM demo_wallet ORDER BY owner;
```

**Expected output:**

| owner | balance |
|---|---|
| asha | 800 |
| ravi | 700 |

**Explanation:** The delete is undone. (Run the previous program first.)

### Program 17: SAVEPOINT

```sql
START TRANSACTION;
UPDATE demo_wallet SET balance = balance + 50 WHERE owner='asha';
SAVEPOINT after_bonus;
UPDATE demo_wallet SET balance = 0 WHERE owner='ravi';
ROLLBACK TO SAVEPOINT after_bonus;
COMMIT;
SELECT * FROM demo_wallet ORDER BY owner;
DROP TABLE demo_wallet;
```

**Expected output:**

| owner | balance |
|---|---|
| asha | 850 |
| ravi | 700 |

**Explanation:** Only the change after the savepoint is undone.

## 8. Common mistakes

- Forgetting to `COMMIT`, which keeps locks open.
- Expecting DDL to roll back.

## 9. Interview questions

**Q. What is autocommit?**  
Each statement is its own transaction unless one is explicitly started.

## 10. Practice problems

1. Insert a row in a transaction, roll back and count.


Solutions: [practice_queries/05_tcl.sql](../practice_queries/05_tcl.sql)
