# Subqueries in SELECT, FROM, WHERE and Nested Subqueries

**Level:** Intermediate  |  **Folder:** `09_SQL_Subqueries`  |  [Examples](../examples/02_subquery_clauses.sql) · [Practice](../practice_queries/02_subquery_clauses.sql)

## 1. Introduction and definition

Subqueries can appear as a column, as a temporary (derived) table, or in a filter, and can be nested.

## 2. Why do we use it?

To build an answer in layers.

## 3. Real-world use

Report columns and pre-aggregation.

## 4. Syntax

```sql
SELECT (SELECT ...) AS x FROM t;
SELECT ... FROM (SELECT ...) AS alias;
```

## 5. Syntax explained

A derived table needs an alias.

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

### Program 06: In SELECT

```sql
SELECT d.department_name, (SELECT COUNT(*) FROM employees e WHERE e.department_id=d.department_id) AS staff FROM departments d ORDER BY d.department_id;
```

**Expected output:**

| department_name | staff |
|---|---|
| Engineering | 4 |
| Data Analytics | 3 |
| Sales | 3 |
| Human Resources | 1 |
| Legal | 0 |

**Explanation:** One value per department.

### Program 07: In FROM

```sql
SELECT t.department_id, t.avg_salary FROM (SELECT department_id, ROUND(AVG(salary),2) AS avg_salary FROM employees GROUP BY department_id) AS t WHERE t.avg_salary > 65000 ORDER BY t.department_id;
```

**Expected output:**

| department_id | avg_salary |
|---|---|
| 1 | 92000.00 |
| 2 | 69000.00 |
| 3 | 66666.67 |

**Explanation:** Filter on an aggregate by wrapping it.

### Program 08: Nested three levels

```sql
SELECT employee_name FROM employees WHERE department_id = (SELECT department_id FROM departments WHERE department_name = (SELECT department_name FROM departments WHERE location='Hyderabad')) ORDER BY employee_id;
```

**Expected output:**

| employee_name |
|---|
| Kamal Basha |
| Priya Nair |
| Divya Menon |

**Explanation:** Inner queries resolve first.

## 8. Common mistakes

- Forgetting the derived-table alias (`ERROR 1248`).

## 9. Interview questions

**Q. What is a scalar subquery?**  
One returning a single row and column.

## 10. Practice problems

1. Each employee with company average.

2. Highest department payroll.


Solutions: [practice_queries/02_subquery_clauses.sql](../practice_queries/02_subquery_clauses.sql)
