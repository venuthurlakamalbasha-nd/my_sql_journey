# COUNT() OVER()

**Level:** Advanced  |  **Folder:** `12_Window_Functions`  |  [Examples](../examples/12_count_over.sql) · [Practice](../practice_queries/12_count_over.sql)

## 1. Introduction and definition

The count over a window, without collapsing rows.

## 2. Why do we use it?

To show a count beside detail rows or cumulatively.

## 3. Real-world use

Leaderboards, month-on-month reports, running balances, de-duplication.

## 4. Syntax

```sql
COUNT(col) OVER (PARTITION BY g ORDER BY c)
```

## 5. Syntax explained

Without ORDER BY the whole partition is used; with it, the result is cumulative.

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

### Program 34: Per partition

```sql
SELECT department_id, employee_name, COUNT(*) OVER(PARTITION BY department_id) AS dept_count FROM employees ORDER BY department_id, employee_id;
```

**Expected output:**

| department_id | employee_name | dept_count |
|---|---|---|
| NULL | Neha Gupta | 1 |
| 1 | Anita Rao | 4 |
| 1 | Rahul Sharma | 4 |
| 1 | Arjun Reddy | 4 |
| 1 | Suresh Kumar | 4 |
| 2 | Kamal Basha | 3 |
| 2 | Priya Nair | 3 |
| 2 | Divya Menon | 3 |
| 3 | Vikram Singh | 3 |
| 3 | Sneha Iyer | 3 |
| 3 | Farhan Ali | 3 |
| 4 | Meera Das | 1 |

**Explanation:** Department-level figure on each row.

### Program 35: Cumulative

```sql
SELECT employee_name, hire_date, COUNT(*) OVER(ORDER BY hire_date, employee_id) AS running_count FROM employees ORDER BY hire_date, employee_id;
```

**Expected output:**

| employee_name | hire_date | running_count |
|---|---|---|
| Anita Rao | 2019-03-15 | 1 |
| Vikram Singh | 2020-05-25 | 2 |
| Rahul Sharma | 2021-07-01 | 3 |
| Meera Das | 2021-09-30 | 4 |
| Arjun Reddy | 2022-02-14 | 5 |
| Priya Nair | 2022-11-20 | 6 |
| Kamal Basha | 2023-01-10 | 7 |
| Sneha Iyer | 2023-06-05 | 8 |
| Suresh Kumar | 2023-08-21 | 9 |
| Farhan Ali | 2024-01-08 | 10 |
| Divya Menon | 2024-03-18 | 11 |
| Neha Gupta | 2024-07-01 | 12 |

**Explanation:** Grows with each hire.

### Program 36: Whole table

```sql
SELECT product_name, COUNT(*) OVER() AS overall_count FROM products ORDER BY product_id;
```

**Expected output:**

| product_name | overall_count |
|---|---|
| Laptop | 8 |
| Mouse | 8 |
| Keyboard | 8 |
| Office Chair | 8 |
| Desk | 8 |
| Notebook | 8 |
| Pen Pack | 8 |
| Monitor | 8 |

**Explanation:** One figure for all rows.

## 8. Common mistakes

- Filtering on a window result in `WHERE`; wrap it in a CTE first.

## 9. Interview questions

**Q. When would you use this?**  
To show a count beside detail rows or cumulatively.

## 10. Practice problems

1. Category count of price.

2. Cumulative count of order item quantity.

3. Course count of marks.

4. Customer order count over time.

5. City count of salary.


Solutions: [practice_queries/12_count_over.sql](../practice_queries/12_count_over.sql)
