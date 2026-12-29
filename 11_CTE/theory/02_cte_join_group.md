# Multiple CTEs, CTE with JOIN, GROUP BY and Subqueries

**Level:** Intermediate  |  **Folder:** `11_CTE`  |  [Examples](../examples/02_cte_join_group.sql) · [Practice](../practice_queries/02_cte_join_group.sql)

## 1. Introduction and definition

Several CTEs can be chained with commas, each able to use earlier ones.

## 2. Why do we use it?

Build an answer as a pipeline.

## 3. Real-world use

Customer segmentation.

## 4. Syntax

```sql
WITH a AS (...), b AS (SELECT ... FROM a) SELECT ... FROM b;
```

## 5. Syntax explained

Only one `WITH` keyword, commas between CTEs.

## Key comparisons and diagrams

| CTE | Subquery | Temporary table |
|---|---|---|
| named, one statement | inline | lasts for the session |
| can recurse | cannot | can be indexed |
| readable reuse | repeats text | reused by many statements |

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

### Program 04: CTE with GROUP BY and JOIN

```sql
WITH dept_stats AS (SELECT department_id, COUNT(*) AS staff, ROUND(AVG(salary),2) AS avg_salary FROM employees GROUP BY department_id)
SELECT d.department_name, s.staff, s.avg_salary FROM dept_stats s JOIN departments d USING(department_id) ORDER BY s.avg_salary DESC;
```

**Expected output:**

| department_name | staff | avg_salary |
|---|---|---|
| Engineering | 4 | 92000.00 |
| Data Analytics | 3 | 69000.00 |
| Sales | 3 | 66666.67 |
| Human Resources | 1 | 60000.00 |

**Explanation:** Aggregate first, join second.

### Program 05: Multiple CTEs

```sql
WITH totals AS (SELECT o.customer_id, SUM(i.quantity*i.unit_price) AS spend FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY o.customer_id),
average AS (SELECT AVG(spend) AS avg_spend FROM totals)
SELECT c.customer_name, t.spend FROM totals t JOIN average a ON t.spend > a.avg_spend JOIN customers c USING(customer_id) ORDER BY t.spend DESC;
```

**Expected output:**

| customer_name | spend |
|---|---|
| Esha Retail | 117300.00 |
| Asha Traders | 117200.00 |

**Explanation:** Customers above average spend.

### Program 06: CTE with a subquery

```sql
WITH eng AS (SELECT * FROM employees WHERE department_id = (SELECT department_id FROM departments WHERE department_name='Engineering'))
SELECT employee_name, salary FROM eng WHERE salary > (SELECT AVG(salary) FROM eng) ORDER BY salary DESC, employee_name;
```

**Expected output:**

| employee_name | salary |
|---|---|
| Anita Rao | 120000.00 |

**Explanation:** A subquery inside and outside the CTE.

## 8. Common mistakes

- Writing `WITH` a second time.

## 9. Interview questions

**Q. CTE vs subquery?**  
A CTE is named, reusable within the statement and can be recursive. Performance is often similar.

**Q. CTE vs temporary table?**  
A temporary table is materialised, can be indexed and survives across statements in a session.

## 10. Practice problems

1. Top spending city.

2. Courses with average marks above 75.

3. Departments paying above the average department payroll.


Solutions: [practice_queries/02_cte_join_group.sql](../practice_queries/02_cte_join_group.sql)
