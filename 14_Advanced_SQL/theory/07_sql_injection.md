# SQL Injection Prevention and Parameterized Queries

**Level:** Advanced  |  **Folder:** `14_Advanced_SQL`  |  [Examples](../examples/07_sql_injection.sql) · [Practice](../practice_queries/07_sql_injection.sql)

## 1. Introduction and definition

**SQL injection** happens when user input is glued into SQL text and changes its meaning. A **parameterized query** sends the SQL and the values separately.

## 2. Why do we use it?

It is one of the most serious web security risks.

## 3. Real-world use

Every login form, search box and API.

## 4. Syntax

```sql
PREPARE stmt FROM 'SELECT ... WHERE col = ?';
EXECUTE stmt USING @value;
DEALLOCATE PREPARE stmt;
```

## 5. Syntax explained

In applications use your driver's placeholders. See [parameterized_query.py](../examples/parameterized_query.py). Also: validate input, give the app least privilege, and never show raw errors to users.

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

### Program 23: How concatenation goes wrong (on your own sample data)

```sql
SET @typed = 'x'' OR ''1''=''1';
SET @unsafe = CONCAT('SELECT COUNT(*) AS rows_returned FROM employees WHERE employee_name = ''', @typed, '''');
PREPARE s FROM @unsafe;
EXECUTE s;
DEALLOCATE PREPARE s;
```

**Expected output:**

| rows_returned |
|---|
| 12 |

**Explanation:** The input became part of the SQL, so every row matches.

### Program 24: The safe version

```sql
PREPARE s FROM 'SELECT COUNT(*) AS rows_returned FROM employees WHERE employee_name = ?';
SET @typed = 'x'' OR ''1''=''1';
EXECUTE s USING @typed;
DEALLOCATE PREPARE s;
```

**Expected output:**

| rows_returned |
|---|
| 0 |

**Explanation:** The same input is treated only as a value and matches nothing.

### Program 25: Reusing a prepared statement

```sql
PREPARE s FROM 'SELECT employee_name FROM employees WHERE department_id = ? ORDER BY employee_id';
SET @d = 2;
EXECUTE s USING @d;
SET @d = 4;
EXECUTE s USING @d;
DEALLOCATE PREPARE s;
```

**Expected output:**

| employee_name |
|---|
| Kamal Basha |
| Priya Nair |
| Divya Menon |

| employee_name |
|---|
| Meera Das |

**Explanation:** Prepare once, execute with different values.

## 8. Common mistakes

- Escaping by hand instead of binding parameters.

## 9. Interview questions

**Q. Do parameters protect table or column names?**  
No. Choose identifiers from an allow-list.

## 10. Practice problems

1. Prepared query for products cheaper than a value.


Solutions: [practice_queries/07_sql_injection.sql](../practice_queries/07_sql_injection.sql)
