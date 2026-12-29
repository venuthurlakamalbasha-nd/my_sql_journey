# BETWEEN, IN, NOT IN, LIKE, NOT LIKE, IS NULL, IS NOT NULL

**Level:** Beginner  |  **Folder:** `04_SQL_Operators`  |  [Examples](../examples/03_range_list_pattern_null.sql) · [Practice](../practice_queries/03_range_list_pattern_null.sql)

## 1. Introduction and definition

`BETWEEN a AND b` is an inclusive range. `IN` matches a list. `LIKE` matches patterns: `%` any number of characters, `_` exactly one. `IS NULL` tests for a missing value.

## 2. Why do we use it?

Shorter and clearer than long chains of OR.

## 3. Real-world use

Salary bands, city lists, searching by name, finding missing data.

## 4. Syntax

```sql
col BETWEEN low AND high
col IN (v1, v2)
col LIKE 'pattern'
col IS [NOT] NULL
```

## 5. Syntax explained

With the default MySQL collation, `LIKE` ignores case. In PostgreSQL it is case sensitive.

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

### Program 12: BETWEEN

```sql
SELECT employee_name, salary FROM employees WHERE salary BETWEEN 60000 AND 72000 ORDER BY salary;
```

**Expected output:**

| employee_name | salary |
|---|---|
| Meera Das | 60000.00 |
| Priya Nair | 65000.00 |
| Kamal Basha | 70000.00 |
| Divya Menon | 72000.00 |

**Explanation:** Both ends are included.

### Program 13: IN

```sql
SELECT employee_name, city FROM employees WHERE city IN ('Delhi','Mumbai') ORDER BY employee_id;
```

**Expected output:**

| employee_name | city |
|---|---|
| Vikram Singh | Mumbai |
| Farhan Ali | Mumbai |
| Neha Gupta | Delhi |

**Explanation:** Matches any value in the list.

### Program 14: NOT IN

```sql
SELECT employee_name, city FROM employees WHERE city NOT IN ('Bengaluru','Hyderabad') ORDER BY employee_id;
```

**Expected output:**

| employee_name | city |
|---|---|
| Kamal Basha | Anantapur |
| Vikram Singh | Mumbai |
| Sneha Iyer | Chennai |
| Farhan Ali | Mumbai |
| Suresh Kumar | Chennai |
| Neha Gupta | Delhi |

**Explanation:** The NULL city row is not returned.

### Program 15: NOT IN with NULL in the list

```sql
SELECT COUNT(*) AS matches FROM employees WHERE department_id NOT IN (1, NULL);
```

**Expected output:**

| matches |
|---|
| 0 |

**Explanation:** A NULL in the list makes the test never true, so the count is 0.

### Program 16: LIKE

```sql
SELECT employee_name FROM employees WHERE employee_name LIKE 'S%' ORDER BY employee_name;
```

**Expected output:**

| employee_name |
|---|
| Sneha Iyer |
| Suresh Kumar |

**Explanation:** Names starting with S.

### Program 17: NOT LIKE

```sql
SELECT employee_name FROM employees WHERE employee_name NOT LIKE '%a%' ORDER BY employee_name;
```

**Expected output:**

*(empty result set — 0 rows)*

**Explanation:** Names with no letter a.

### Program 18: IS NULL and IS NOT NULL

```sql
SELECT employee_name, department_id, city FROM employees WHERE department_id IS NULL OR city IS NULL ORDER BY employee_id;
SELECT COUNT(*) AS with_city FROM employees WHERE city IS NOT NULL;
```

**Expected output:**

| employee_name | department_id | city |
|---|---|---|
| Meera Das | 4 | NULL |
| Neha Gupta | NULL | Delhi |

| with_city |
|---|
| 11 |

**Explanation:** Finds missing values, then counts present ones.

## 8. Common mistakes

- `= NULL` returns nothing.
- `BETWEEN 100 AND 50` returns nothing; low value goes first.

## 9. Interview questions

**Q. How do you search for a literal % sign?**  
Escape it: `LIKE '%\%%'`.

## 10. Practice problems

1. Names whose second letter is r.

2. Salary outside 55000 to 85000.

3. Hired in 2023 using BETWEEN.

4. Employees without a manager.

5. Names ending with 'a' or 'i'.


Solutions: [practice_queries/03_range_list_pattern_null.sql](../practice_queries/03_range_list_pattern_null.sql)
