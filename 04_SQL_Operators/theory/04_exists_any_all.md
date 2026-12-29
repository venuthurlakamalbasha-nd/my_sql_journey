# EXISTS, NOT EXISTS, ANY, ALL

**Level:** Intermediate  |  **Folder:** `04_SQL_Operators`  |  [Examples](../examples/04_exists_any_all.sql) · [Practice](../practice_queries/04_exists_any_all.sql)

## 1. Introduction and definition

`EXISTS` is true when a subquery returns at least one row. `ANY` is true if the comparison holds for some value; `ALL` if it holds for every value.

## 2. Why do we use it?

To test related data without listing it.

## 3. Real-world use

Departments that have staff; salaries above everyone in another team.

## 4. Syntax

```sql
WHERE [NOT] EXISTS (SELECT 1 FROM t WHERE correlation)
WHERE col > ANY (SELECT ...)
WHERE col > ALL (SELECT ...)
```

## 5. Syntax explained

`= ANY` means the same as `IN`. If the subquery is empty, `ALL` is true and `ANY` is false.

## 6. Sample tables

Load them first: see [DATABASE_SETUP_GUIDE](../../DATABASE_SETUP_GUIDE.md).

**`departments`**

| department_id | department_name | location |
|---|---|---|
| 1 | Engineering | Bengaluru |
| 2 | Data Analytics | Hyderabad |
| 3 | Sales | Mumbai |
| 4 | Human Resources | Chennai |
| 5 | Legal | Delhi |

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

### Program 19: EXISTS

```sql
SELECT d.department_name FROM departments d WHERE EXISTS (SELECT 1 FROM employees e WHERE e.department_id = d.department_id) ORDER BY d.department_id;
```

**Expected output:**

| department_name |
|---|
| Engineering |
| Data Analytics |
| Sales |
| Human Resources |

**Explanation:** Departments with at least one employee.

### Program 20: NOT EXISTS

```sql
SELECT d.department_name FROM departments d WHERE NOT EXISTS (SELECT 1 FROM employees e WHERE e.department_id = d.department_id) ORDER BY d.department_id;
```

**Expected output:**

| department_name |
|---|
| Legal |

**Explanation:** Departments with nobody.

### Program 21: ANY

```sql
SELECT employee_name, salary FROM employees WHERE salary > ANY (SELECT salary FROM employees WHERE department_id = 1) ORDER BY salary, employee_id;
```

**Expected output:**

| employee_name | salary |
|---|---|
| Rahul Sharma | 85000.00 |
| Arjun Reddy | 85000.00 |
| Vikram Singh | 90000.00 |
| Anita Rao | 120000.00 |

**Explanation:** Above the lowest department 1 salary.

### Program 22: ALL

```sql
SELECT employee_name, salary FROM employees WHERE salary > ALL (SELECT salary FROM employees WHERE department_id = 3) ORDER BY salary;
```

**Expected output:**

| employee_name | salary |
|---|---|
| Anita Rao | 120000.00 |

**Explanation:** Above the highest department 3 salary.

### Program 23: = ANY is IN

```sql
SELECT employee_name FROM employees WHERE department_id = ANY (SELECT department_id FROM departments WHERE location='Mumbai') ORDER BY employee_id;
```

**Expected output:**

| employee_name |
|---|
| Vikram Singh |
| Sneha Iyer |
| Farhan Ali |

**Explanation:** Employees of departments located in Mumbai.

## 8. Common mistakes

- Forgetting the correlation inside `EXISTS`, which makes it true for every row.

## 9. Interview questions

**Q. EXISTS vs IN?**  
EXISTS tests for a row and handles NULL safely with NOT; IN compares values. The optimizer often treats them alike.

## 10. Practice problems

1. Employees who have at least one report.

2. Employees with no reports.

3. Salary below all department 1 salaries.

4. Customers who have ordered.

5. Products never ordered.


Solutions: [practice_queries/04_exists_any_all.sql](../practice_queries/04_exists_any_all.sql)
