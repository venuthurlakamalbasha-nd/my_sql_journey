# LAG()

**Level:** Advanced  |  **Folder:** `12_Window_Functions`  |  [Examples](../examples/06_lag.sql) · [Practice](../practice_queries/06_lag.sql)

## 1. Introduction and definition

Returns a value from the previous row in the window.

## 2. Why do we use it?

To compare a row with the one before it.

## 3. Real-world use

Leaderboards, month-on-month reports, running balances, de-duplication.

## 4. Syntax

```sql
LAG(col, offset, default) OVER (PARTITION BY g ORDER BY c)
```

## 5. Syntax explained

Offset is 1 by default; without a default the edge row gets NULL.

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

### Program 16: By hire date

```sql
SELECT employee_name, hire_date, LAG(employee_name) OVER(ORDER BY hire_date) AS previous_hire FROM employees ORDER BY hire_date;
```

**Expected output:**

| employee_name | hire_date | previous_hire |
|---|---|---|
| Anita Rao | 2019-03-15 | NULL |
| Vikram Singh | 2020-05-25 | Anita Rao |
| Rahul Sharma | 2021-07-01 | Vikram Singh |
| Meera Das | 2021-09-30 | Rahul Sharma |
| Arjun Reddy | 2022-02-14 | Meera Das |
| Priya Nair | 2022-11-20 | Arjun Reddy |
| Kamal Basha | 2023-01-10 | Priya Nair |
| Sneha Iyer | 2023-06-05 | Kamal Basha |
| Suresh Kumar | 2023-08-21 | Sneha Iyer |
| Farhan Ali | 2024-01-08 | Suresh Kumar |
| Divya Menon | 2024-03-18 | Farhan Ali |
| Neha Gupta | 2024-07-01 | Divya Menon |

**Explanation:** Looks one row before.

### Program 17: Monthly revenue change

```sql
WITH m AS (SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS mth, SUM(i.quantity*i.unit_price) AS revenue FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY mth)
SELECT mth, revenue, LAG(revenue) OVER(ORDER BY mth) AS previous_month, revenue - LAG(revenue) OVER(ORDER BY mth) AS difference FROM m ORDER BY mth;
```

**Expected output:**

| mth | revenue | previous_month | difference |
|---|---|---|---|
| 2025-01 | 86200.00 | NULL | NULL |
| 2025-02 | 11500.00 | 86200.00 | -74700.00 |
| 2025-03 | 108000.00 | 11500.00 | 96500.00 |
| 2025-04 | 49100.00 | 108000.00 | -58900.00 |
| 2025-05 | 55000.00 | 49100.00 | 5900.00 |
| 2025-06 | 9300.00 | 55000.00 | -45700.00 |

**Explanation:** Compares neighbouring months.

### Program 18: Offset and default

```sql
SELECT employee_name, salary, LAG(salary,2,0) OVER(ORDER BY salary, employee_id) AS two_rows_before FROM employees ORDER BY salary, employee_id;
```

**Expected output:**

| employee_name | salary | two_rows_before |
|---|---|---|
| Neha Gupta | 50000.00 | 0.00 |
| Sneha Iyer | 55000.00 | 0.00 |
| Farhan Ali | 55000.00 | 50000.00 |
| Meera Das | 60000.00 | 55000.00 |
| Priya Nair | 65000.00 | 55000.00 |
| Kamal Basha | 70000.00 | 60000.00 |
| Divya Menon | 72000.00 | 65000.00 |
| Suresh Kumar | 78000.00 | 70000.00 |
| Rahul Sharma | 85000.00 | 72000.00 |
| Arjun Reddy | 85000.00 | 78000.00 |
| Vikram Singh | 90000.00 | 85000.00 |
| Anita Rao | 120000.00 | 85000.00 |

**Explanation:** Two rows away, 0 when none exists.

## 8. Common mistakes

- Filtering on a window result in `WHERE`; wrap it in a CTE first.

## 9. Interview questions

**Q. When would you use this?**  
To compare a row with the one before it.

## 10. Practice problems

1. Previous salary within department.

2. Previous order date per customer.

3. Days between consecutive orders.

4. Previous product price.

5. Previous student's age by id.


Solutions: [practice_queries/06_lag.sql](../practice_queries/06_lag.sql)
