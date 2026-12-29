# INNER JOIN

**Level:** Beginner  |  **Folder:** `08_SQL_Joins`  |  [Examples](../examples/01_inner_join.sql) · [Practice](../practice_queries/01_inner_join.sql)

## 1. Introduction and definition

Returns only the rows that match in both tables.

## 2. Why do we use it?

To combine related facts.

## 3. Real-world use

Orders with customer names.

## 4. Syntax

```sql
SELECT cols FROM a INNER JOIN b ON a.key = b.key;
```

## 5. Syntax explained

`ON` states how rows match. `JOIN` alone means `INNER JOIN`.

## Key comparisons and diagrams

```text
   A         B
 (    (#####)    )     ##### = returned: only the overlap
```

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

### Program 01: Employees with department names

```sql
SELECT e.employee_name, d.department_name FROM employees e INNER JOIN departments d ON d.department_id=e.department_id ORDER BY e.employee_id;
```

**Expected output:**

| employee_name | department_name |
|---|---|
| Anita Rao | Engineering |
| Rahul Sharma | Engineering |
| Kamal Basha | Data Analytics |
| Priya Nair | Data Analytics |
| Vikram Singh | Sales |
| Sneha Iyer | Sales |
| Arjun Reddy | Engineering |
| Meera Das | Human Resources |
| Farhan Ali | Sales |
| Divya Menon | Data Analytics |
| Suresh Kumar | Engineering |

**Explanation:** Neha (no department) and Legal (no employees) are both missing.

### Program 02: Join with a filter

```sql
SELECT e.employee_name, d.location, e.salary FROM employees e JOIN departments d ON d.department_id=e.department_id WHERE d.location='Bengaluru' ORDER BY e.salary DESC, e.employee_id;
```

**Expected output:**

| employee_name | location | salary |
|---|---|---|
| Anita Rao | Bengaluru | 120000.00 |
| Rahul Sharma | Bengaluru | 85000.00 |
| Arjun Reddy | Bengaluru | 85000.00 |
| Suresh Kumar | Bengaluru | 78000.00 |

**Explanation:** Filter on a column from the joined table.

### Program 03: USING shorthand

```sql
SELECT employee_name, department_name FROM employees JOIN departments USING (department_id) WHERE department_id=2 ORDER BY employee_name;
```

**Expected output:**

| employee_name | department_name |
|---|---|
| Divya Menon | Data Analytics |
| Kamal Basha | Data Analytics |
| Priya Nair | Data Analytics |

**Explanation:** `USING` works when the column names are identical.

## 8. Common mistakes

- Forgetting `ON`, which in MySQL produces a cross join.

## 9. Interview questions

**Q. Do NULL keys match in a join?**  
No, NULL never equals NULL.

## 10. Practice problems

1. Orders with customer names (first five).

2. Order items with product names for order 1001.

3. Enrollments with student and marks above 85.


Solutions: [practice_queries/01_inner_join.sql](../practice_queries/01_inner_join.sql)
