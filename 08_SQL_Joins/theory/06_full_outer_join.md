# FULL OUTER JOIN and the MySQL Alternative

**Level:** Advanced  |  **Folder:** `08_SQL_Joins`  |  [Examples](../examples/06_full_outer_join.sql) · [Practice](../practice_queries/06_full_outer_join.sql)

## 1. Introduction and definition

Keeps unmatched rows from both sides.

## 2. Why do we use it?

For reconciliation between two lists.

## 3. Real-world use

Comparing two systems' records.

## 4. Syntax

```sql
-- PostgreSQL / SQL Server (NOT MySQL):
-- SELECT ... FROM a FULL OUTER JOIN b ON ...;
-- MySQL:
SELECT ... FROM a LEFT JOIN b ON ...
UNION ALL
SELECT ... FROM a RIGHT JOIN b ON ... WHERE a.key IS NULL;
```

## 5. Syntax explained

MySQL has no `FULL OUTER JOIN`. SQLite supports it from 3.39.

## Key comparisons and diagrams

```text
 (####(#####)####)     everything
```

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

**`departments`**

| department_id | department_name | location |
|---|---|---|
| 1 | Engineering | Bengaluru |
| 2 | Data Analytics | Hyderabad |
| 3 | Sales | Mumbai |
| 4 | Human Resources | Chennai |
| 5 | Legal | Delhi |

## 7. Examples, output and explanation

### Program 16: MySQL emulation

```sql
SELECT e.employee_name, d.department_name FROM employees e LEFT JOIN departments d ON d.department_id=e.department_id
UNION ALL
SELECT e.employee_name, d.department_name FROM employees e RIGHT JOIN departments d ON d.department_id=e.department_id WHERE e.employee_id IS NULL
ORDER BY department_name, employee_name;
```

**Expected output:**

| employee_name | department_name |
|---|---|
| Neha Gupta | NULL |
| Divya Menon | Data Analytics |
| Kamal Basha | Data Analytics |
| Priya Nair | Data Analytics |
| Anita Rao | Engineering |
| Arjun Reddy | Engineering |
| Rahul Sharma | Engineering |
| Suresh Kumar | Engineering |
| Meera Das | Human Resources |
| NULL | Legal |
| Farhan Ali | Sales |
| Sneha Iyer | Sales |
| Vikram Singh | Sales |

**Explanation:** Includes Neha (no department) and Legal (no employee).

### Program 17: Only the unmatched rows

```sql
SELECT e.employee_name, d.department_name FROM employees e LEFT JOIN departments d ON d.department_id=e.department_id WHERE d.department_id IS NULL
UNION ALL
SELECT e.employee_name, d.department_name FROM employees e RIGHT JOIN departments d ON d.department_id=e.department_id WHERE e.employee_id IS NULL
ORDER BY department_name, employee_name;
```

**Expected output:**

| employee_name | department_name |
|---|---|
| Neha Gupta | NULL |
| NULL | Legal |

**Explanation:** The two mismatches only.

### Program 18: FULL OUTER JOIN fails in MySQL

```sql
SELECT * FROM employees e FULL OUTER JOIN departments d ON d.department_id=e.department_id;
```

**Actual error:**

```text
ERROR 1064: You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'FULL OUTER JOIN departments d ON d.department_id=e.department_id' at line 1
```

**Explanation:** MySQL reads FULL as a table alias, then rejects OUTER.

## 8. Common mistakes

- Using `UNION` (which can remove genuine duplicate rows) instead of `UNION ALL` with the NULL filter.

## 9. Interview questions

**Q. How to do a full outer join in MySQL?**  
LEFT JOIN, UNION ALL, then the right-only rows.

## 10. Practice problems

1. Full match of students and enrollments for student 7.


Solutions: [practice_queries/06_full_outer_join.sql](../practice_queries/06_full_outer_join.sql)
