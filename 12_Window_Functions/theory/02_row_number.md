# ROW_NUMBER()

**Level:** Advanced  |  **Folder:** `12_Window_Functions`  |  [Examples](../examples/02_row_number.sql) · [Practice](../practice_queries/02_row_number.sql)

## 1. Introduction and definition

Numbers rows 1,2,3... in the window order, even for ties.

## 2. Why do we use it?

To pick exactly one row per group or paginate.

## 3. Real-world use

Leaderboards, month-on-month reports, running balances, de-duplication.

## 4. Syntax

```sql
ROW_NUMBER() OVER (PARTITION BY g ORDER BY c)
```

## 5. Syntax explained

Add a unique tie-breaker to ORDER BY for repeatable results.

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

### Program 04: Company-wide numbering

```sql
SELECT ROW_NUMBER() OVER(ORDER BY salary DESC, employee_id) AS rn, employee_name, salary FROM employees ORDER BY rn;
```

**Expected output:**

| rn | employee_name | salary |
|---|---|---|
| 1 | Anita Rao | 120000.00 |
| 2 | Vikram Singh | 90000.00 |
| 3 | Rahul Sharma | 85000.00 |
| 4 | Arjun Reddy | 85000.00 |
| 5 | Suresh Kumar | 78000.00 |
| 6 | Divya Menon | 72000.00 |
| 7 | Kamal Basha | 70000.00 |
| 8 | Priya Nair | 65000.00 |
| 9 | Meera Das | 60000.00 |
| 10 | Sneha Iyer | 55000.00 |
| 11 | Farhan Ali | 55000.00 |
| 12 | Neha Gupta | 50000.00 |

**Explanation:** Unique numbers.

### Program 05: Numbering per department

```sql
SELECT department_id, employee_name, ROW_NUMBER() OVER(PARTITION BY department_id ORDER BY hire_date) AS join_order FROM employees ORDER BY department_id, join_order;
```

**Expected output:**

| department_id | employee_name | join_order |
|---|---|---|
| NULL | Neha Gupta | 1 |
| 1 | Anita Rao | 1 |
| 1 | Rahul Sharma | 2 |
| 1 | Arjun Reddy | 3 |
| 1 | Suresh Kumar | 4 |
| 2 | Priya Nair | 1 |
| 2 | Kamal Basha | 2 |
| 2 | Divya Menon | 3 |
| 3 | Vikram Singh | 1 |
| 3 | Sneha Iyer | 2 |
| 3 | Farhan Ali | 3 |
| 4 | Meera Das | 1 |

**Explanation:** Restarts in each department.

### Program 06: Top earner per department

```sql
WITH r AS (SELECT department_id, employee_name, salary, ROW_NUMBER() OVER(PARTITION BY department_id ORDER BY salary DESC, employee_id) AS rn FROM employees)
SELECT department_id, employee_name, salary FROM r WHERE rn=1 ORDER BY department_id;
```

**Expected output:**

| department_id | employee_name | salary |
|---|---|---|
| NULL | Neha Gupta | 50000.00 |
| 1 | Anita Rao | 120000.00 |
| 2 | Divya Menon | 72000.00 |
| 3 | Vikram Singh | 90000.00 |
| 4 | Meera Das | 60000.00 |

**Explanation:** One row per department.

## 8. Common mistakes

- Filtering on a window result in `WHERE`; wrap it in a CTE first.

## 9. Interview questions

**Q. When would you use this?**  
To pick exactly one row per group or paginate.

## 10. Practice problems

1. Number employees alphabetically.

2. Latest hire per department.

3. Rows 4 to 6 by salary.

4. First order of each customer.

5. Costliest product per category.


Solutions: [practice_queries/02_row_number.sql](../practice_queries/02_row_number.sql)
