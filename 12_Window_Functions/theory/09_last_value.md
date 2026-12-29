# LAST_VALUE()

**Level:** Advanced  |  **Folder:** `12_Window_Functions`  |  [Examples](../examples/09_last_value.sql) · [Practice](../practice_queries/09_last_value.sql)

## 1. Introduction and definition

Returns the last value in the window frame.

## 2. Why do we use it?

To compare every row with the last one.

## 3. Real-world use

Leaderboards, month-on-month reports, running balances, de-duplication.

## 4. Syntax

```sql
LAST_VALUE(col) OVER (PARTITION BY g ORDER BY c ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
```

## 5. Syntax explained

**Default frame trap:** with ORDER BY, the frame ends at the current row (and its peers), so LAST_VALUE needs an explicit full frame.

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

### Program 25: Lowest paid in department

```sql
SELECT department_id, employee_name, salary, LAST_VALUE(employee_name) OVER(PARTITION BY department_id ORDER BY salary DESC, employee_id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS lowest_paid FROM employees ORDER BY department_id, salary DESC, employee_id;
```

**Expected output:**

| department_id | employee_name | salary | lowest_paid |
|---|---|---|---|
| NULL | Neha Gupta | 50000.00 | Neha Gupta |
| 1 | Anita Rao | 120000.00 | Suresh Kumar |
| 1 | Rahul Sharma | 85000.00 | Suresh Kumar |
| 1 | Arjun Reddy | 85000.00 | Suresh Kumar |
| 1 | Suresh Kumar | 78000.00 | Suresh Kumar |
| 2 | Divya Menon | 72000.00 | Priya Nair |
| 2 | Kamal Basha | 70000.00 | Priya Nair |
| 2 | Priya Nair | 65000.00 | Priya Nair |
| 3 | Vikram Singh | 90000.00 | Farhan Ali |
| 3 | Sneha Iyer | 55000.00 | Farhan Ali |
| 3 | Farhan Ali | 55000.00 | Farhan Ali |
| 4 | Meera Das | 60000.00 | Meera Das |

**Explanation:** The last row of the ordered partition.

### Program 26: First or last hire overall

```sql
SELECT employee_name, LAST_VALUE(employee_name) OVER(ORDER BY hire_date ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS last_hired FROM employees ORDER BY employee_id LIMIT 4;
```

**Expected output:**

| employee_name | last_hired |
|---|---|
| Anita Rao | Neha Gupta |
| Rahul Sharma | Neha Gupta |
| Kamal Basha | Neha Gupta |
| Priya Nair | Neha Gupta |

**Explanation:** Same value on every row.

### Program 27: The default frame trap

```sql
SELECT employee_name, salary, LAST_VALUE(salary) OVER(ORDER BY salary DESC) AS default_frame, LAST_VALUE(salary) OVER(ORDER BY salary DESC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS full_frame FROM employees ORDER BY salary DESC, employee_id;
```

**Expected output:**

| employee_name | salary | default_frame | full_frame |
|---|---|---|---|
| Anita Rao | 120000.00 | 120000.00 | 50000.00 |
| Vikram Singh | 90000.00 | 90000.00 | 50000.00 |
| Rahul Sharma | 85000.00 | 85000.00 | 50000.00 |
| Arjun Reddy | 85000.00 | 85000.00 | 50000.00 |
| Suresh Kumar | 78000.00 | 78000.00 | 50000.00 |
| Divya Menon | 72000.00 | 72000.00 | 50000.00 |
| Kamal Basha | 70000.00 | 70000.00 | 50000.00 |
| Priya Nair | 65000.00 | 65000.00 | 50000.00 |
| Meera Das | 60000.00 | 60000.00 | 50000.00 |
| Sneha Iyer | 55000.00 | 55000.00 | 50000.00 |
| Farhan Ali | 55000.00 | 55000.00 | 50000.00 |
| Neha Gupta | 50000.00 | 50000.00 | 50000.00 |

**Explanation:** Default frame follows the current row.

## 8. Common mistakes

- Filtering on a window result in `WHERE`; wrap it in a CTE first.

## 9. Interview questions

**Q. When would you use this?**  
To compare every row with the last one.

## 10. Practice problems

1. Last product per category by price.

2. Last order date per customer.

3. Last student admitted (by date, id).

4. Last mark per course ordered by marks.

5. Last employee per city alphabetically.


Solutions: [practice_queries/09_last_value.sql](../practice_queries/09_last_value.sql)
