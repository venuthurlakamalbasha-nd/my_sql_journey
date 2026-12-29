# FIRST_VALUE()

**Level:** Advanced  |  **Folder:** `12_Window_Functions`  |  [Examples](../examples/08_first_value.sql) · [Practice](../practice_queries/08_first_value.sql)

## 1. Introduction and definition

Returns the first value in the window frame.

## 2. Why do we use it?

To compare every row with the first one.

## 3. Real-world use

Leaderboards, month-on-month reports, running balances, de-duplication.

## 4. Syntax

```sql
FIRST_VALUE(col) OVER (PARTITION BY g ORDER BY c)
```

## 5. Syntax explained

The frame starts at the partition start by default.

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

### Program 22: Highest paid in department

```sql
SELECT department_id, employee_name, salary, FIRST_VALUE(employee_name) OVER(PARTITION BY department_id ORDER BY salary DESC, employee_id) AS highest_paid FROM employees ORDER BY department_id, salary DESC, employee_id;
```

**Expected output:**

| department_id | employee_name | salary | highest_paid |
|---|---|---|---|
| NULL | Neha Gupta | 50000.00 | Neha Gupta |
| 1 | Anita Rao | 120000.00 | Anita Rao |
| 1 | Rahul Sharma | 85000.00 | Anita Rao |
| 1 | Arjun Reddy | 85000.00 | Anita Rao |
| 1 | Suresh Kumar | 78000.00 | Anita Rao |
| 2 | Divya Menon | 72000.00 | Divya Menon |
| 2 | Kamal Basha | 70000.00 | Divya Menon |
| 2 | Priya Nair | 65000.00 | Divya Menon |
| 3 | Vikram Singh | 90000.00 | Vikram Singh |
| 3 | Sneha Iyer | 55000.00 | Vikram Singh |
| 3 | Farhan Ali | 55000.00 | Vikram Singh |
| 4 | Meera Das | 60000.00 | Meera Das |

**Explanation:** The first row of the ordered partition.

### Program 23: First or last hire overall

```sql
SELECT employee_name, FIRST_VALUE(employee_name) OVER(ORDER BY hire_date) AS first_hired FROM employees ORDER BY employee_id LIMIT 4;
```

**Expected output:**

| employee_name | first_hired |
|---|---|
| Anita Rao | Anita Rao |
| Rahul Sharma | Anita Rao |
| Kamal Basha | Anita Rao |
| Priya Nair | Anita Rao |

**Explanation:** Same value on every row.

### Program 24: Difference from the top

```sql
SELECT employee_name, FIRST_VALUE(salary) OVER(ORDER BY salary DESC)-salary AS behind_top FROM employees ORDER BY behind_top, employee_id;
```

**Expected output:**

| employee_name | behind_top |
|---|---|
| Anita Rao | 0.00 |
| Vikram Singh | 30000.00 |
| Rahul Sharma | 35000.00 |
| Arjun Reddy | 35000.00 |
| Suresh Kumar | 42000.00 |
| Divya Menon | 48000.00 |
| Kamal Basha | 50000.00 |
| Priya Nair | 55000.00 |
| Meera Das | 60000.00 |
| Sneha Iyer | 65000.00 |
| Farhan Ali | 65000.00 |
| Neha Gupta | 70000.00 |

**Explanation:** Gap to the highest salary.

## 8. Common mistakes

- Filtering on a window result in `WHERE`; wrap it in a CTE first.

## 9. Interview questions

**Q. When would you use this?**  
To compare every row with the first one.

## 10. Practice problems

1. First product per category by price.

2. First order date per customer.

3. First student admitted (by date, id).

4. First mark per course ordered by marks.

5. First employee per city alphabetically.


Solutions: [practice_queries/08_first_value.sql](../practice_queries/08_first_value.sql)
