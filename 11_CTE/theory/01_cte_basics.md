# Introduction, WITH Clause and Simple CTE

**Level:** Intermediate  |  **Folder:** `11_CTE`  |  [Examples](../examples/01_cte_basics.sql) · [Practice](../practice_queries/01_cte_basics.sql)

## 1. Introduction and definition

A **CTE** is a named temporary result that exists only for one statement.

## 2. Why do we use it?

It makes complex queries readable, step by step.

## 3. Real-world use

Layered reports.

## 4. Syntax

```sql
WITH name AS (
    SELECT ...
)
SELECT ... FROM name;
```

## 5. Syntax explained

Define first, then use the name like a table.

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

### Program 01: Simple CTE

```sql
WITH high_paid AS (SELECT employee_name, salary FROM employees WHERE salary >= 80000)
SELECT * FROM high_paid ORDER BY salary DESC, employee_name;
```

**Expected output:**

| employee_name | salary |
|---|---|
| Anita Rao | 120000.00 |
| Vikram Singh | 90000.00 |
| Arjun Reddy | 85000.00 |
| Rahul Sharma | 85000.00 |

**Explanation:** The filter is named and then queried.

### Program 02: CTE with column names

```sql
WITH yearly (name, annual) AS (SELECT employee_name, salary*12 FROM employees)
SELECT * FROM yearly WHERE annual > 1000000 ORDER BY annual DESC, name;
```

**Expected output:**

| name | annual |
|---|---|
| Anita Rao | 1440000.00 |
| Vikram Singh | 1080000.00 |
| Arjun Reddy | 1020000.00 |
| Rahul Sharma | 1020000.00 |

**Explanation:** Columns are named in the header.

### Program 03: CTE referenced twice

```sql
WITH dept_pay AS (SELECT department_id, SUM(salary) AS total FROM employees WHERE department_id IS NOT NULL GROUP BY department_id)
SELECT department_id, total FROM dept_pay WHERE total = (SELECT MAX(total) FROM dept_pay);
```

**Expected output:**

| department_id | total |
|---|---|
| 1 | 368000.00 |

**Explanation:** No need to repeat the aggregation.

## 8. Common mistakes

- Expecting the CTE to exist in the next statement.

## 9. Interview questions

**Q. Is a CTE stored?**  
No; it lives only during its statement.

## 10. Practice problems

1. CTE of delivered orders, then count.

2. CTE of students above 20.

3. CTE of out-of-stock products.


Solutions: [practice_queries/01_cte_basics.sql](../practice_queries/01_cte_basics.sql)
