# Correlated Subqueries, EXISTS and NOT EXISTS

**Level:** Advanced  |  **Folder:** `09_SQL_Subqueries`  |  [Examples](../examples/03_correlated_exists.sql) · [Practice](../practice_queries/03_correlated_exists.sql)

## 1. Introduction and definition

A correlated subquery uses a column of the outer query.

## 2. Why do we use it?

To compare a row with its own group.

## 3. Real-world use

Above department average; missing related rows.

## 4. Syntax

```sql
SELECT ... FROM t a WHERE a.x > (SELECT AVG(x) FROM t b WHERE b.g = a.g);
```

## 5. Syntax explained

The optimizer may rewrite it, but think of it as running once per outer row.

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

### Program 09: Above own department average

```sql
SELECT e.employee_name, e.department_id, e.salary FROM employees e WHERE e.salary > (SELECT AVG(x.salary) FROM employees x WHERE x.department_id=e.department_id) ORDER BY e.department_id, e.employee_id;
```

**Expected output:**

| employee_name | department_id | salary |
|---|---|---|
| Anita Rao | 1 | 120000.00 |
| Kamal Basha | 2 | 70000.00 |
| Divya Menon | 2 | 72000.00 |
| Vikram Singh | 3 | 90000.00 |

**Explanation:** Each row is compared with its department.

### Program 10: Departments without employees

```sql
SELECT d.department_name FROM departments d WHERE NOT EXISTS (SELECT 1 FROM employees e WHERE e.department_id=d.department_id);
```

**Expected output:**

| department_name |
|---|
| Legal |

**Explanation:** Returns Legal.

### Program 11: The NOT IN trap

```sql
SELECT department_name FROM departments WHERE department_id NOT IN (SELECT department_id FROM employees);
```

**Expected output:**

*(empty result set — 0 rows)*

**Explanation:** Returns nothing because the subquery contains a NULL. Prefer NOT EXISTS.

### Program 12: Latest hire per department

```sql
SELECT e.employee_name, e.department_id, e.hire_date FROM employees e WHERE e.hire_date=(SELECT MAX(x.hire_date) FROM employees x WHERE x.department_id=e.department_id) ORDER BY e.department_id;
```

**Expected output:**

| employee_name | department_id | hire_date |
|---|---|---|
| Suresh Kumar | 1 | 2023-08-21 |
| Divya Menon | 2 | 2024-03-18 |
| Farhan Ali | 3 | 2024-01-08 |
| Meera Das | 4 | 2021-09-30 |

**Explanation:** Correlation on the department.

## 8. Common mistakes

- Ambiguous column names between inner and outer query.

## 9. Interview questions

**Q. Why can NOT IN return no rows?**  
If the list contains NULL, the test is never true.

## 10. Practice problems

1. Products priced above their category average.

2. Customers with a cancelled order.


Solutions: [practice_queries/03_correlated_exists.sql](../practice_queries/03_correlated_exists.sql)
