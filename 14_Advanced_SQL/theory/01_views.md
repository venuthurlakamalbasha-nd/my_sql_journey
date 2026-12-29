# Views: Create, Update and Drop

**Level:** Intermediate  |  **Folder:** `14_Advanced_SQL`  |  [Examples](../examples/01_views.sql) · [Practice](../practice_queries/01_views.sql)

## 1. Introduction and definition

A **view** is a saved query that behaves like a virtual table.

## 2. Why do we use it?

To simplify queries and hide columns.

## 3. Real-world use

Giving HR a directory without salaries.

## 4. Syntax

```sql
CREATE [OR REPLACE] VIEW v AS SELECT ... [WITH CHECK OPTION];
DROP VIEW IF EXISTS v;
```

## 5. Syntax explained

General concept. A view is updatable only when each view row maps to one table row (no aggregates, DISTINCT, GROUP BY or UNION). `OR REPLACE` is MySQL/PostgreSQL syntax.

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

### Program 01: Create and query

```sql
CREATE OR REPLACE VIEW v_directory AS SELECT employee_id, employee_name, city FROM employees;
SELECT * FROM v_directory WHERE city='Bengaluru' ORDER BY employee_id;
```

**Expected output:**

| employee_id | employee_name | city |
|---|---|---|
| 1 | Anita Rao | Bengaluru |
| 2 | Rahul Sharma | Bengaluru |
| 10 | Divya Menon | Bengaluru |

**Explanation:** The view stores the query, not the data.

### Program 02: Update through a view

```sql
DROP TABLE IF EXISTS demo_base;
CREATE TABLE demo_base (id INT PRIMARY KEY, qty INT);
INSERT INTO demo_base VALUES (1,5),(2,20);
CREATE OR REPLACE VIEW v_low AS SELECT id, qty FROM demo_base WHERE qty < 10 WITH CHECK OPTION;
UPDATE v_low SET qty=8 WHERE id=1;
SELECT * FROM demo_base ORDER BY id;
```

**Expected output:**

| id | qty |
|---|---|
| 1 | 8 |
| 2 | 20 |

**Explanation:** The base table changes.

### Program 03: WITH CHECK OPTION

```sql
UPDATE v_low SET qty=50 WHERE id=1;
```

**Actual error:**

```text
ERROR 1369: CHECK OPTION failed 'sql_journey.v_low'
```

**Explanation:** The new row would leave the view, so it is rejected. (Run the previous program first.)

### Program 04: Drop views

```sql
DROP VIEW IF EXISTS v_directory, v_low;
DROP TABLE IF EXISTS demo_base;
SHOW TABLES LIKE 'v\_%';
```

**Expected output:**

*(empty result set — 0 rows)*

**Explanation:** Data in base tables is not affected by dropping a view.

## 8. Common mistakes

- Thinking a normal view caches results.

## 9. Interview questions

**Q. Does MySQL have materialised views?**  
No; use a summary table refreshed by jobs or triggers. PostgreSQL has them.

## 10. Practice problems

1. View of delivered orders, count it, drop it.


Solutions: [practice_queries/01_views.sql](../practice_queries/01_views.sql)
