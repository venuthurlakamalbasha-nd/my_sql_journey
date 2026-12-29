# Indexes: Clustered, Secondary, Unique and Composite

**Level:** Advanced  |  **Folder:** `14_Advanced_SQL`  |  [Examples](../examples/02_indexes.sql) · [Practice](../practice_queries/02_indexes.sql)

## 1. Introduction and definition

An **index** is a sorted structure (usually a B+tree) that helps find rows without scanning the table.

## 2. Why do we use it?

To speed up filtering, joining and sorting.

## 3. Real-world use

Lookups by email, orders by customer and date.

## 4. Syntax

```sql
CREATE [UNIQUE] INDEX name ON t (col1, col2);
DROP INDEX name ON t;
SHOW INDEX FROM t;
```

## 5. Syntax explained

Indexes cost storage and slow down writes. `DROP INDEX ... ON` is MySQL syntax.

## Key comparisons and diagrams

| Database | Clustered index behaviour |
|---|---|
| MySQL InnoDB | The primary key IS the clustered index; secondary indexes store the primary key |
| SQL Server | You may choose one clustered index per table; others are non-clustered |
| PostgreSQL | Tables are heaps; `CLUSTER` reorders once but is not maintained |
| SQLite | Rows are ordered by rowid unless `WITHOUT ROWID` |

**Leftmost prefix:** an index on `(a, b)` helps `WHERE a=?` and `WHERE a=? AND b=?`, but usually not `WHERE b=?` alone.

## 6. Sample tables

Load them first: see [DATABASE_SETUP_GUIDE](../../DATABASE_SETUP_GUIDE.md).

**`employees`**

| employee_id | employee_name | email | department_id | manager_id | salary | hire_date | city |
|---|---|---|---|---|---|---|---|
| 1 | Anita Rao | anita@example.com | 1 | NULL | 120000.00 | 2019-03-15 | Bengaluru |
| 2 | Rahul Sharma | rahul@example.com | 1 | 1 | 85000.00 | 2021-07-01 | Bengaluru |
| 3 | Kamal Basha | kamal@example.com | 2 | 1 | 70000.00 | 2023-01-10 | Anantapur |
| 4 | Priya Nair | priya@example.com | 2 | 3 | 65000.00 | 2022-11-20 | Hyderabad |
| 5 | Vikram Singh | vikram@example.com | 3 | 1 | 90000.00 | 2020-05-25 | Mumbai |
| 6 | Sneha Iyer | sneha@example.com | 3 | 5 | 55000.00 | 2023-06-05 | Chennai |
| 7 | Arjun Reddy | arjun@example.com | 1 | 2 | 85000.00 | 2022-02-14 | Hyderabad |
| 8 | Meera Das | meera@example.com | 4 | 1 | 60000.00 | 2021-09-30 | NULL |
| 9 | Farhan Ali | farhan@example.com | 3 | 5 | 55000.00 | 2024-01-08 | Mumbai |
| 10 | Divya Menon | divya@example.com | 2 | 3 | 72000.00 | 2024-03-18 | Bengaluru |
| 11 | Suresh Kumar | suresh@example.com | 1 | 2 | 78000.00 | 2023-08-21 | Chennai |
| 12 | Neha Gupta | neha@example.com | NULL | 1 | 50000.00 | 2024-07-01 | Delhi |

## 7. Examples, output and explanation

### Program 05: Composite index

```sql
DROP TABLE IF EXISTS demo_idx;
CREATE TABLE demo_idx AS SELECT * FROM employees;
ALTER TABLE demo_idx ADD PRIMARY KEY (employee_id);
CREATE INDEX idx_dept_salary ON demo_idx (department_id, salary);
SELECT index_name, seq_in_index, column_name, non_unique FROM information_schema.statistics WHERE table_schema=DATABASE() AND table_name='demo_idx' ORDER BY index_name, seq_in_index;
```

**Expected output:**

| INDEX_NAME | SEQ_IN_INDEX | COLUMN_NAME | NON_UNIQUE |
|---|---|---|---|
| idx_dept_salary | 1 | department_id | 1 |
| idx_dept_salary | 2 | salary | 1 |
| PRIMARY | 1 | employee_id | 0 |

**Explanation:** Lists the clustered primary key and the two-column index.

### Program 06: Plan before and after

```sql
EXPLAIN SELECT employee_name FROM demo_idx WHERE email='kamal@example.com';
CREATE UNIQUE INDEX idx_email ON demo_idx (email);
EXPLAIN SELECT employee_name FROM demo_idx WHERE email='kamal@example.com';
```

**Expected output:**

| id | select_type | table | partitions | type | possible_keys | key | key_len | ref | rows | filtered | Extra |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | SIMPLE | demo_idx | NULL | ALL | NULL | NULL | NULL | NULL | 12 | 10.0 | Using where |

| id | select_type | table | partitions | type | possible_keys | key | key_len | ref | rows | filtered | Extra |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | SIMPLE | demo_idx | NULL | const | idx_email | idx_email | 322 | const | 1 | 100.0 | NULL |

**Explanation:** The type changes from `ALL` (full scan) to `const`. (Run the previous program first.)

### Program 07: Unique index rejects duplicates

```sql
INSERT INTO demo_idx (employee_id, employee_name, email, salary, hire_date) VALUES (50,'X','kamal@example.com',1,'2025-01-01');
```

**Actual error:**

```text
ERROR 1062: Duplicate entry 'kamal@example.com' for key 'demo_idx.idx_email'
```

**Explanation:** A unique index also enforces a rule.

### Program 08: Drop an index

```sql
DROP INDEX idx_email ON demo_idx;
SELECT COUNT(DISTINCT index_name) AS indexes_left FROM information_schema.statistics WHERE table_schema=DATABASE() AND table_name='demo_idx';
DROP TABLE demo_idx;
```

**Expected output:**

| indexes_left |
|---|
| 2 |

**Explanation:** Two indexes remain: PRIMARY and the composite one.

## 8. Common mistakes

- Indexing every column.

## 9. Interview questions

**Q. What is a covering index?**  
One containing all columns a query needs, so the table rows are not read.

## 10. Practice problems

1. Show indexes of the order_items table.


Solutions: [practice_queries/02_indexes.sql](../practice_queries/02_indexes.sql)
