# Introduction to SQL Command Categories

**Level:** Beginner  |  **Folder:** `01_SQL_Introduction`  |  [Examples](../examples/03_command_families.sql) · [Practice](../practice_queries/03_command_families.sql)

## 1. Introduction and definition

SQL commands are grouped by purpose: **DDL** (structure), **DML** (change data), **DQL** (read data), **DCL** (permissions), **TCL** (transactions).

## 2. Why do we use it?

Knowing the family tells you what a command affects and whether it can be rolled back.

## 3. Real-world use

Developers use DDL at deployment, DML in applications, DQL in reports, DCL for security, TCL for money transfers.

## 4. Syntax

```sql
CREATE TABLE ... ;          -- DDL
INSERT INTO ... ;           -- DML
SELECT ... ;                -- DQL
GRANT ... ;                 -- DCL
COMMIT;                     -- TCL
```

## 5. Syntax explained

Details and examples of each are in folder `03_SQL_Commands`.

## 6. Sample tables

The examples below create any table they need, so no sample table is required.

## 7. Examples, output and explanation

### Program 07: DDL, DML and DQL together

```sql
DROP TABLE IF EXISTS demo_notes;
CREATE TABLE demo_notes (note_id INT PRIMARY KEY, note VARCHAR(50));
INSERT INTO demo_notes VALUES (1, 'first note');
SELECT * FROM demo_notes;
DROP TABLE demo_notes;
```

**Expected output:**

| note_id | note |
|---|---|
| 1 | first note |

**Explanation:** Create a structure, add a row, read it, remove the structure.

### Program 08: TCL: undo a change

```sql
DROP TABLE IF EXISTS demo_notes;
CREATE TABLE demo_notes (note_id INT PRIMARY KEY);
START TRANSACTION;
INSERT INTO demo_notes VALUES (1);
ROLLBACK;
SELECT COUNT(*) AS rows_after_rollback FROM demo_notes;
DROP TABLE demo_notes;
```

**Expected output:**

| rows_after_rollback |
|---|
| 0 |

**Explanation:** The insert is cancelled by `ROLLBACK`.

### Program 09: DCL: look at your own privileges

```sql
-- unordered
SELECT CURRENT_USER() AS logged_in_as;
```

**Expected output:**

| logged_in_as |
|---|
| builder@localhost |

**Explanation:** `CURRENT_USER()` shows the account whose privileges apply. The result depends on your login.

## 8. Common mistakes

- Expecting `ROLLBACK` to undo `DROP TABLE`. In MySQL, DDL commits automatically.

## 9. Interview questions

**Q. Which category is SELECT?**  
DQL (some books place it under DML).

## 10. Practice problems

1. Create a table demo_city with one column, insert two cities, read them, drop it.


Solutions: [practice_queries/03_command_families.sql](../practice_queries/03_command_families.sql)
