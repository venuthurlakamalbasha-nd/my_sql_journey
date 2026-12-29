# NULL Functions: IFNULL, COALESCE, NULLIF

**Level:** Beginner  |  **Folder:** `06_SQL_Functions`  |  [Examples](../examples/04_null_functions.sql) · [Practice](../practice_queries/04_null_functions.sql)

## 1. Introduction and definition

`IFNULL(a,b)` returns b if a is NULL. `COALESCE(a,b,c...)` returns the first non-NULL. `NULLIF(a,b)` returns NULL if a equals b.

## 2. Why do we use it?

NULL means unknown, and arithmetic with it gives NULL.

## 3. Real-world use

Default labels, safe division.

## 4. Syntax

```sql
IFNULL(expr, fallback)
COALESCE(e1, e2, ..., en)
NULLIF(e1, e2)
```

## 5. Syntax explained

`COALESCE` and `NULLIF` are standard; `IFNULL` is MySQL and SQLite (SQL Server uses `ISNULL`).

## 6. Sample tables

Load them first: see [DATABASE_SETUP_GUIDE](../../DATABASE_SETUP_GUIDE.md).

**`customers`**

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |
| 4 | Deepak Jain | deepak@example.com | Delhi | 2025-01-20 |
| 5 | Esha Retail | esha@example.com | Bengaluru | 2025-02-11 |
| 6 | Ganesh Rao | ganesh@example.com | Hyderabad | 2025-03-03 |
| 7 | Harini S | NULL | Chennai | 2025-03-28 |
| 8 | Imran Khan | imran@example.com | Pune | 2025-04-10 |

**`enrollments`**

| enrollment_id | student_id | course_id | marks |
|---|---|---|---|
| 1 | 1 | 1 | 88 |
| 2 | 1 | 2 | 76 |
| 3 | 2 | 1 | 95 |
| 4 | 2 | 3 | 82 |
| 5 | 3 | 1 | 67 |
| 6 | 3 | 2 | 91 |
| 7 | 3 | 3 | 74 |
| 8 | 4 | 2 | 85 |
| 9 | 4 | 1 | 88 |
| 10 | 5 | 3 | 45 |
| 11 | 5 | 2 | NULL |
| 12 | 6 | 1 | 72 |

## 7. Examples, output and explanation

### Program 19: IFNULL

```sql
SELECT customer_name, IFNULL(email,'no email') AS email FROM customers ORDER BY customer_id;
```

**Expected output:**

| customer_name | email |
|---|---|
| Asha Traders | asha@example.com |
| Bharat Stores | bharat@example.com |
| Chitra Mart | no email |
| Deepak Jain | deepak@example.com |
| Esha Retail | esha@example.com |
| Ganesh Rao | ganesh@example.com |
| Harini S | no email |
| Imran Khan | imran@example.com |

**Explanation:** Replaces missing emails.

### Program 20: COALESCE

```sql
SELECT COALESCE(NULL, NULL, 'third', 'fourth') AS first_present;
```

**Expected output:**

| first_present |
|---|
| third |

**Explanation:** Picks the first present value.

### Program 21: NULLIF for safe division

```sql
SELECT 100 / NULLIF(0,0) AS safe_result, NULLIF(5,7) AS unchanged;
```

**Expected output:**

| safe_result | unchanged |
|---|---|
| NULL | 5 |

**Explanation:** Turns a zero divisor into NULL.

### Program 22: NULL in aggregates

```sql
SELECT COUNT(*) AS all_rows, COUNT(marks) AS graded, AVG(marks) AS avg_graded, AVG(COALESCE(marks,0)) AS avg_null_as_zero FROM enrollments;
```

**Expected output:**

| all_rows | graded | avg_graded | avg_null_as_zero |
|---|---|---|---|
| 12 | 11 | 78.4545 | 71.9167 |

**Explanation:** Aggregates skip NULL; replacing it with 0 changes the meaning.

## 8. Common mistakes

- Treating NULL as zero or empty string.

## 9. Interview questions

**Q. IFNULL vs COALESCE?**  
COALESCE takes many arguments and is standard; IFNULL takes two.

## 10. Practice problems

1. Show marks with 'Pending' when missing.

2. Contact: email else city.

3. Make 'Cancelled' status NULL.


Solutions: [practice_queries/04_null_functions.sql](../practice_queries/04_null_functions.sql)
