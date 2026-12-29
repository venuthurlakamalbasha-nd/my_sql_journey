# HAVING and WHERE vs HAVING

**Level:** Beginner  |  **Folder:** `07_SQL_Aggregation`  |  [Examples](../examples/02_having.sql) · [Practice](../practice_queries/02_having.sql)

## 1. Introduction and definition

`HAVING` filters groups after aggregation; `WHERE` filters rows before it.

## 2. Why do we use it?

Aggregates cannot be used in `WHERE`.

## 3. Real-world use

Customers who spent more than a threshold.

## 4. Syntax

```sql
SELECT g, AGG(c) FROM t WHERE row_condition GROUP BY g HAVING group_condition;
```

## 5. Syntax explained

Order of work: WHERE, then GROUP BY, then HAVING.

## Key comparisons and diagrams

| | WHERE | HAVING |
|---|---|---|
| Filters | rows | groups |
| Runs | before grouping | after grouping |
| Aggregates allowed | no | yes |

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

### Program 05: Departments with 3 or more employees

```sql
SELECT department_id, COUNT(*) AS n FROM employees GROUP BY department_id HAVING COUNT(*) >= 3 ORDER BY department_id;
```

**Expected output:**

| department_id | n |
|---|---|
| 1 | 4 |
| 2 | 3 |
| 3 | 3 |

**Explanation:** Small groups are removed.

### Program 06: WHERE and HAVING together

```sql
SELECT department_id, ROUND(AVG(salary),2) AS avg_salary FROM employees WHERE hire_date >= '2022-01-01' GROUP BY department_id HAVING AVG(salary) > 60000 ORDER BY department_id;
```

**Expected output:**

| department_id | avg_salary |
|---|---|
| 1 | 81500.00 |
| 2 | 69000.00 |

**Explanation:** Rows filtered first, then groups.

### Program 07: Cities with more than one employee

```sql
SELECT city, COUNT(*) AS n FROM employees WHERE city IS NOT NULL GROUP BY city HAVING n > 1 ORDER BY city;
```

**Expected output:**

| city | n |
|---|---|
| Bengaluru | 3 |
| Chennai | 2 |
| Hyderabad | 2 |
| Mumbai | 2 |

**Explanation:** MySQL allows the alias in HAVING.

### Program 08: Aggregate in WHERE

```sql
SELECT department_id FROM employees WHERE COUNT(*) > 2 GROUP BY department_id;
```

**Actual error:**

```text
ERROR 1111: Invalid use of group function
```

**Explanation:** Use HAVING instead.

## 8. Common mistakes

- Putting row filters in HAVING, which wastes work.

## 9. Interview questions

**Q. Can HAVING be used without GROUP BY?**  
Yes; the whole result is treated as one group.

## 10. Practice problems

1. Departments whose total salary exceeds 200000.

2. Customers with more than one order.

3. Duplicate salaries.


Solutions: [practice_queries/02_having.sql](../practice_queries/02_having.sql)
