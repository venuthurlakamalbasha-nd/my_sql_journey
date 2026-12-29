# GROUP BY (one and many columns) and Multiple Aggregates

**Level:** Beginner  |  **Folder:** `07_SQL_Aggregation`  |  [Examples](../examples/01_group_by.sql) · [Practice](../practice_queries/01_group_by.sql)

## 1. Introduction and definition

`GROUP BY` puts rows with the same values into one group, and aggregates run per group.

## 2. Why do we use it?

To answer "per department", "per month", "per customer".

## 3. Real-world use

Headcount and salary reports.

## 4. Syntax

```sql
SELECT group_col, AGG(col) FROM t GROUP BY group_col;
```

## 5. Syntax explained

Every selected non-aggregated column should be in `GROUP BY` (MySQL enforces this with `ONLY_FULL_GROUP_BY`).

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

### Program 01: Department-wise employee count

```sql
SELECT department_id, COUNT(*) AS employee_count FROM employees GROUP BY department_id ORDER BY department_id;
```

**Expected output:**

| department_id | employee_count |
|---|---|
| NULL | 1 |
| 1 | 4 |
| 2 | 3 |
| 3 | 3 |
| 4 | 1 |

**Explanation:** NULL department forms its own group.

### Program 02: Highest and average salary by department

```sql
SELECT department_id, COUNT(*) AS n, MAX(salary) AS highest, ROUND(AVG(salary),2) AS average FROM employees GROUP BY department_id ORDER BY department_id;
```

**Expected output:**

| department_id | n | highest | average |
|---|---|---|---|
| NULL | 1 | 50000.00 | 50000.00 |
| 1 | 4 | 120000.00 | 92000.00 |
| 2 | 3 | 72000.00 | 69000.00 |
| 3 | 3 | 90000.00 | 66666.67 |
| 4 | 1 | 60000.00 | 60000.00 |

**Explanation:** Several aggregates at once.

### Program 03: Group by two columns

```sql
SELECT department_id, city, COUNT(*) AS n FROM employees GROUP BY department_id, city ORDER BY department_id, city;
```

**Expected output:**

| department_id | city | n |
|---|---|---|
| NULL | Delhi | 1 |
| 1 | Bengaluru | 2 |
| 1 | Chennai | 1 |
| 1 | Hyderabad | 1 |
| 2 | Anantapur | 1 |
| 2 | Bengaluru | 1 |
| 2 | Hyderabad | 1 |
| 3 | Chennai | 1 |
| 3 | Mumbai | 2 |
| 4 | NULL | 1 |

**Explanation:** One group per unique pair.

### Program 04: Subtotals with ROLLUP (MySQL syntax)

```sql
SELECT department_id, SUM(salary) AS total FROM employees WHERE department_id IS NOT NULL GROUP BY department_id WITH ROLLUP ORDER BY department_id IS NULL, department_id;
```

**Expected output:**

| department_id | total |
|---|---|
| 1 | 368000.00 |
| 2 | 207000.00 |
| 3 | 200000.00 |
| 4 | 60000.00 |
| NULL | 835000.00 |

**Explanation:** The NULL row is the grand total.

## 8. Common mistakes

- Selecting a column that is neither grouped nor aggregated.

## 9. Interview questions

**Q. Does GROUP BY sort results?**  
Not in MySQL 8.0; add ORDER BY.

## 10. Practice problems

1. Employees per city.

2. Total salary per department.

3. Products per category.


Solutions: [practice_queries/01_group_by.sql](../practice_queries/01_group_by.sql)
