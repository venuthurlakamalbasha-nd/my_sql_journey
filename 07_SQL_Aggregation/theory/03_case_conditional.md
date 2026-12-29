# CASE WHEN, COUNT and SUM with Conditions

**Level:** Intermediate  |  **Folder:** `07_SQL_Aggregation`  |  [Examples](../examples/03_case_conditional.sql) · [Practice](../practice_queries/03_case_conditional.sql)

## 1. Introduction and definition

`CASE` is SQL's if/else. Inside an aggregate it counts or sums only matching rows.

## 2. Why do we use it?

To create categories and pivot-style reports in one pass.

## 3. Real-world use

Delivered vs cancelled orders, salary bands.

## 4. Syntax

```sql
CASE WHEN condition THEN value [WHEN ...] ELSE value END
SUM(CASE WHEN condition THEN 1 ELSE 0 END)
```

## 5. Syntax explained

The first true `WHEN` wins. Without `ELSE`, the result is NULL.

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

**`orders`**

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |
| 1004 | 1 | 2025-02-18 | Delivered |
| 1005 | 4 | 2025-03-07 | Cancelled |
| 1006 | 5 | 2025-03-15 | Delivered |
| 1007 | 2 | 2025-04-02 | Delivered |
| 1008 | 6 | 2025-04-22 | Delivered |
| 1009 | 1 | 2025-05-09 | Delivered |
| 1010 | 7 | 2025-05-30 | Pending |
| 1011 | 5 | 2025-06-14 | Delivered |
| 1012 | 3 | 2025-06-27 | Pending |

## 7. Examples, output and explanation

### Program 09: Salary bands

```sql
SELECT employee_name, salary, CASE WHEN salary >= 85000 THEN 'High' WHEN salary >= 60000 THEN 'Medium' ELSE 'Entry' END AS band FROM employees ORDER BY salary DESC, employee_id;
```

**Expected output:**

| employee_name | salary | band |
|---|---|---|
| Anita Rao | 120000.00 | High |
| Vikram Singh | 90000.00 | High |
| Rahul Sharma | 85000.00 | High |
| Arjun Reddy | 85000.00 | High |
| Suresh Kumar | 78000.00 | Medium |
| Divya Menon | 72000.00 | Medium |
| Kamal Basha | 70000.00 | Medium |
| Priya Nair | 65000.00 | Medium |
| Meera Das | 60000.00 | Medium |
| Sneha Iyer | 55000.00 | Entry |
| Farhan Ali | 55000.00 | Entry |
| Neha Gupta | 50000.00 | Entry |

**Explanation:** Checks run top to bottom.

### Program 10: Count with conditions

```sql
SELECT COUNT(*) AS total, SUM(status='Delivered') AS delivered, COUNT(CASE WHEN status='Pending' THEN 1 END) AS pending, COUNT(CASE WHEN status='Cancelled' THEN 1 END) AS cancelled FROM orders;
```

**Expected output:**

| total | delivered | pending | cancelled |
|---|---|---|---|
| 12 | 9 | 2 | 1 |

**Explanation:** `SUM(status='Delivered')` is a MySQL shortcut; CASE is portable.

### Program 11: Sum with conditions

```sql
SELECT department_id, SUM(CASE WHEN hire_date < '2022-01-01' THEN salary ELSE 0 END) AS senior_pay, SUM(CASE WHEN hire_date >= '2022-01-01' THEN salary ELSE 0 END) AS recent_pay FROM employees GROUP BY department_id ORDER BY department_id;
```

**Expected output:**

| department_id | senior_pay | recent_pay |
|---|---|---|
| NULL | 0.00 | 50000.00 |
| 1 | 205000.00 | 163000.00 |
| 2 | 0.00 | 207000.00 |
| 3 | 90000.00 | 110000.00 |
| 4 | 60000.00 | 0.00 |

**Explanation:** Two totals side by side.

### Program 12: Group by a CASE expression

```sql
SELECT CASE WHEN salary >= 70000 THEN '70k+' ELSE 'below 70k' END AS band, COUNT(*) AS n FROM employees GROUP BY band ORDER BY band;
```

**Expected output:**

| band | n |
|---|---|
| 70k+ | 7 |
| below 70k | 5 |

**Explanation:** Groups by the computed label.

## 8. Common mistakes

- `COUNT(CASE ... ELSE 0 END)` counts every row, because 0 is not NULL.

## 9. Interview questions

**Q. How do you pivot rows to columns in MySQL?**  
Conditional aggregation with CASE.

## 10. Practice problems

1. Pass/fail count of graded enrollments (pass >= 50).

2. Delivered orders per customer.

3. Label products as In stock or Out.


Solutions: [practice_queries/03_case_conditional.sql](../practice_queries/03_case_conditional.sql)
