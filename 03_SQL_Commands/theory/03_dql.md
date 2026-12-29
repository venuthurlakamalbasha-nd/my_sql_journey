# DQL: SELECT

**Level:** Beginner  |  **Folder:** `03_SQL_Commands`  |  [Examples](../examples/03_dql.sql) · [Practice](../practice_queries/03_dql.sql)

## 1. Introduction and definition

**Data Query Language** reads data with `SELECT`, without changing it.

## 2. Why do we use it?

Every report, screen and dashboard starts with a query.

## 3. Real-world use

Listing products, showing an account statement.

## 4. Syntax

```sql
SELECT columns FROM table WHERE condition GROUP BY cols HAVING condition ORDER BY cols LIMIT n;
```

## 5. Syntax explained

Logical processing order: FROM/JOIN → WHERE → GROUP BY → HAVING → SELECT (window functions) → DISTINCT → ORDER BY → LIMIT.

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

### Program 09: Choose columns

```sql
SELECT employee_name, salary FROM employees ORDER BY salary DESC, employee_name LIMIT 5;
```

**Expected output:**

| employee_name | salary |
|---|---|
| Anita Rao | 120000.00 |
| Vikram Singh | 90000.00 |
| Arjun Reddy | 85000.00 |
| Rahul Sharma | 85000.00 |
| Suresh Kumar | 78000.00 |

**Explanation:** Top five earners; the name breaks ties.

### Program 10: Calculated column

```sql
SELECT employee_name, salary * 12 AS annual_salary FROM employees WHERE department_id = 2 ORDER BY employee_name;
```

**Expected output:**

| employee_name | annual_salary |
|---|---|
| Divya Menon | 864000.00 |
| Kamal Basha | 840000.00 |
| Priya Nair | 780000.00 |

**Explanation:** Expressions are computed per row; the table is unchanged.

### Program 11: SELECT without a table

```sql
SELECT 25 * 4 AS product, 'SQL' AS word;
```

**Expected output:**

| product | word |
|---|---|
| 100 | SQL |

**Explanation:** MySQL allows expressions with no `FROM`.

## 8. Common mistakes

- `SELECT *` in application code.
- Using a column alias in `WHERE` (not allowed, because WHERE runs first).

## 9. Interview questions

**Q. What is the logical order of a SELECT?**  
FROM, WHERE, GROUP BY, HAVING, SELECT, DISTINCT, ORDER BY, LIMIT.

## 10. Practice problems

1. Names and cities of department 1.


Solutions: [practice_queries/03_dql.sql](../practice_queries/03_dql.sql)
