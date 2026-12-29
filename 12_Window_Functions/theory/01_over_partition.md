# OVER(), PARTITION BY and ORDER BY

**Level:** Advanced  |  **Folder:** `12_Window_Functions`  |  [Examples](../examples/01_over_partition.sql) · [Practice](../practice_queries/01_over_partition.sql)

## 1. Introduction and definition

A **window function** computes a value from a set of rows related to the current row, and keeps every row. `OVER()` defines that window.

## 2. Why do we use it?

To show detail and summary side by side.

## 3. Real-world use

Leaderboards, month-on-month reports, running balances, de-duplication.

## 4. Syntax

```sql
function() OVER (PARTITION BY col ORDER BY col [frame])
```

## 5. Syntax explained

`PARTITION BY` splits rows into groups. `ORDER BY` inside OVER orders rows within each group.

## Key comparisons and diagrams

| GROUP BY | PARTITION BY |
|---|---|
| one row per group | keeps all rows |

| Aggregate | Window |
|---|---|
| collapses rows | adds a column |

In a query, windows run after WHERE, GROUP BY and HAVING, and before the final ORDER BY and LIMIT.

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

### Program 01: Empty OVER()

```sql
SELECT employee_name, salary, SUM(salary) OVER() AS company_total FROM employees ORDER BY employee_id LIMIT 5;
```

**Expected output:**

| employee_name | salary | company_total |
|---|---|---|
| Anita Rao | 120000.00 | 885000.00 |
| Rahul Sharma | 85000.00 | 885000.00 |
| Kamal Basha | 70000.00 | 885000.00 |
| Priya Nair | 65000.00 | 885000.00 |
| Vikram Singh | 90000.00 | 885000.00 |

**Explanation:** The window is the whole table (computed before LIMIT).

### Program 02: PARTITION BY

```sql
SELECT employee_name, department_id, ROUND(AVG(salary) OVER(PARTITION BY department_id),2) AS dept_avg FROM employees ORDER BY department_id, employee_id;
```

**Expected output:**

| employee_name | department_id | dept_avg |
|---|---|---|
| Neha Gupta | NULL | 50000.00 |
| Anita Rao | 1 | 92000.00 |
| Rahul Sharma | 1 | 92000.00 |
| Arjun Reddy | 1 | 92000.00 |
| Suresh Kumar | 1 | 92000.00 |
| Kamal Basha | 2 | 69000.00 |
| Priya Nair | 2 | 69000.00 |
| Divya Menon | 2 | 69000.00 |
| Vikram Singh | 3 | 66666.67 |
| Sneha Iyer | 3 | 66666.67 |
| Farhan Ali | 3 | 66666.67 |
| Meera Das | 4 | 60000.00 |

**Explanation:** One average per department, repeated on each row.

### Program 03: ORDER BY inside OVER

```sql
SELECT employee_name, hire_date, COUNT(*) OVER(ORDER BY hire_date) AS hired_so_far FROM employees ORDER BY hire_date;
```

**Expected output:**

| employee_name | hire_date | hired_so_far |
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

**Explanation:** Ordering turns the aggregate into a cumulative one.

## 8. Common mistakes

- Filtering on a window result in `WHERE`; wrap it in a CTE first.

## 9. Interview questions

**Q. Aggregate vs window function?**  
An aggregate with GROUP BY collapses rows; a window function keeps them.

**Q. Can a window function be used in WHERE?**  
No.

## 10. Practice problems

1. Show each salary with the company maximum.

2. Each salary's difference from department average.

3. Headcount per department on every row.

4. Percent of total payroll.

5. Department minimum beside each employee.


Solutions: [practice_queries/01_over_partition.sql](../practice_queries/01_over_partition.sql)
