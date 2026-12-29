# DDL: CREATE, ALTER, RENAME, TRUNCATE, DROP

**Level:** Beginner  |  **Folder:** `03_SQL_Commands`  |  [Examples](../examples/01_ddl.sql) · [Practice](../practice_queries/01_ddl.sql)

## 1. Introduction and definition

**Data Definition Language** creates and changes the structure of database objects.

## 2. Why do we use it?

Tables must exist and evolve as requirements change.

## 3. Real-world use

Adding a `phone` column in a new release, clearing a staging table before a nightly load.

## 4. Syntax

```sql
CREATE TABLE t (col type);
ALTER TABLE t ADD col type | MODIFY col type | RENAME COLUMN a TO b | DROP COLUMN col;
RENAME TABLE old TO new;
TRUNCATE TABLE t;
DROP TABLE IF EXISTS t;
```

## 5. Syntax explained

In MySQL every DDL statement commits the current transaction. `MODIFY` and `RENAME TABLE` are MySQL syntax.

## Key comparisons and diagrams

| | DELETE | TRUNCATE | DROP |
|---|---|---|---|
| Removes | chosen rows | all rows | rows and table |
| WHERE | yes | no | no |
| Rollback (MySQL) | yes, in a transaction | no | no |
| Resets AUTO_INCREMENT | no | yes | n/a |
| Fires delete triggers | yes | no | no |

| | DDL | DML | DQL |
|---|---|---|---|
| Acts on | structure | data | reads data |
| Examples | CREATE, ALTER | INSERT, UPDATE | SELECT |

## 6. Sample tables

The examples below create any table they need, so no sample table is required.

## 7. Examples, output and explanation

### Program 01: CREATE and ALTER

```sql
DROP TABLE IF EXISTS demo_item, demo_product;
CREATE TABLE demo_item (id INT PRIMARY KEY, title VARCHAR(30));
ALTER TABLE demo_item ADD price DECIMAL(8,2) DEFAULT 0;
ALTER TABLE demo_item MODIFY title VARCHAR(60) NOT NULL;
ALTER TABLE demo_item RENAME COLUMN title TO item_name;
SHOW COLUMNS FROM demo_item;
```

**Expected output:**

| Field | Type | Null | Key | Default | Extra |
|---|---|---|---|---|---|
| id | int | NO | PRI | NULL |  |
| item_name | varchar(60) | NO |  | NULL |  |
| price | decimal(8,2) | YES |  | 0.00 |  |

**Explanation:** A column is added, widened and renamed.

### Program 02: RENAME a table

```sql
DROP TABLE IF EXISTS demo_item, demo_product;
CREATE TABLE demo_item (id INT PRIMARY KEY);
RENAME TABLE demo_item TO demo_product;
SHOW TABLES LIKE 'demo_product';
```

**Expected output:**

| Tables_in_sql_journey (demo_product) |
|---|
| demo_product |

**Explanation:** Only the name changes; data stays.

### Program 03: TRUNCATE resets the counter, DELETE does not

```sql
DROP TABLE IF EXISTS demo_log;
CREATE TABLE demo_log (id INT AUTO_INCREMENT PRIMARY KEY, msg VARCHAR(20));
INSERT INTO demo_log (msg) VALUES ('a'),('b');
DELETE FROM demo_log;
INSERT INTO demo_log (msg) VALUES ('after delete');
SELECT * FROM demo_log;
TRUNCATE TABLE demo_log;
INSERT INTO demo_log (msg) VALUES ('after truncate');
SELECT * FROM demo_log;
```

**Expected output:**

| id | msg |
|---|---|
| 3 | after delete |

| id | msg |
|---|---|
| 1 | after truncate |

**Explanation:** After `DELETE` the next id is 3; after `TRUNCATE` it restarts at 1.

### Program 04: DROP removes the table itself

```sql
DROP TABLE IF EXISTS demo_log;
SELECT * FROM demo_log;
```

**Actual error:**

```text
ERROR 1146: Table 'sql_journey.demo_log' doesn't exist
```

**Explanation:** The structure is gone, so selecting from it fails.

## 8. Common mistakes

- Running `DROP` or `TRUNCATE` on the wrong database. Check `SELECT DATABASE();` first.

## 9. Interview questions

**Q. DELETE vs TRUNCATE vs DROP?**  
DELETE removes chosen rows and can be rolled back; TRUNCATE empties the table quickly; DROP removes the table.

## 10. Practice problems

1. Create demo_emp(id), add a name column, show columns, drop it.


Solutions: [practice_queries/01_ddl.sql](../practice_queries/01_ddl.sql)
