# Subqueries with INSERT, UPDATE and DELETE

**Level:** Intermediate  |  **Folder:** `09_SQL_Subqueries`  |  [Examples](../examples/04_subquery_dml.sql) · [Practice](../practice_queries/04_subquery_dml.sql)

## 1. Introduction and definition

Subqueries can supply rows to insert or decide which rows change.

## 2. Why do we use it?

To change data based on other data.

## 3. Real-world use

Archiving, bulk raises.

## 4. Syntax

```sql
INSERT INTO t2 SELECT ... FROM t1 WHERE ...;
UPDATE t SET col=(SELECT ...) WHERE id IN (SELECT ...);
```

## 5. Syntax explained

MySQL does not allow a subquery to read the table being updated unless it is wrapped in a derived table.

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

### Program 13: INSERT with subquery

```sql
DROP TABLE IF EXISTS demo_emp;
CREATE TABLE demo_emp AS SELECT employee_id, employee_name, department_id, salary FROM employees WHERE 1=0;
INSERT INTO demo_emp SELECT employee_id, employee_name, department_id, salary FROM employees WHERE department_id IN (SELECT department_id FROM departments WHERE location IN ('Bengaluru','Mumbai'));
SELECT * FROM demo_emp ORDER BY employee_id;
```

**Expected output:**

| employee_id | employee_name | department_id | salary |
|---|---|---|---|
| 1 | Anita Rao | 1 | 120000.00 |
| 2 | Rahul Sharma | 1 | 85000.00 |
| 5 | Vikram Singh | 3 | 90000.00 |
| 6 | Sneha Iyer | 3 | 55000.00 |
| 7 | Arjun Reddy | 1 | 85000.00 |
| 9 | Farhan Ali | 3 | 55000.00 |
| 11 | Suresh Kumar | 1 | 78000.00 |

**Explanation:** Copies selected employees.

### Program 14: UPDATE with subquery

```sql
UPDATE demo_emp SET salary = salary+5000 WHERE salary < (SELECT avg_sal FROM (SELECT AVG(salary) AS avg_sal FROM demo_emp) t);
SELECT * FROM demo_emp ORDER BY employee_id;
```

**Expected output:**

| employee_id | employee_name | department_id | salary |
|---|---|---|---|
| 1 | Anita Rao | 1 | 120000.00 |
| 2 | Rahul Sharma | 1 | 85000.00 |
| 5 | Vikram Singh | 3 | 90000.00 |
| 6 | Sneha Iyer | 3 | 60000.00 |
| 7 | Arjun Reddy | 1 | 85000.00 |
| 9 | Farhan Ali | 3 | 60000.00 |
| 11 | Suresh Kumar | 1 | 83000.00 |

**Explanation:** The derived table avoids error 1093. (Run the previous program first.)

### Program 15: DELETE with subquery

```sql
DELETE FROM demo_emp WHERE department_id = (SELECT department_id FROM departments WHERE department_name='Sales');
SELECT COUNT(*) AS remaining FROM demo_emp;
DROP TABLE demo_emp;
```

**Expected output:**

| remaining |
|---|
| 4 |

**Explanation:** Removes one department's rows.

## 8. Common mistakes

- Error 1093: updating a table while selecting from it directly.

## 9. Interview questions

**Q. How to work around error 1093?**  
Wrap the inner query in a derived table or use a join update.

## 10. Practice problems

1. Make a table of customers who ordered.


Solutions: [practice_queries/04_subquery_dml.sql](../practice_queries/04_subquery_dml.sql)
