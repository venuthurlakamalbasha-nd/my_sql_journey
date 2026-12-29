# Date and Time Functions

**Level:** Beginner  |  **Folder:** `06_SQL_Functions`  |  [Examples](../examples/03_date_functions.sql) · [Practice](../practice_queries/03_date_functions.sql)

## 1. Introduction and definition

Functions that read and calculate dates.

## 2. Why do we use it?

Most business data is analysed over time.

## 3. Real-world use

Age of an order, monthly reports, due dates.

## 4. Syntax

```sql
NOW() CURDATE() CURTIME() DATE(dt) YEAR(d) MONTH(d) DAY(d)
DATEDIFF(end,start)  DATE_ADD(d, INTERVAL n unit)  DATE_SUB(d, INTERVAL n unit)  EXTRACT(unit FROM d)
```

## 5. Syntax explained

`DATEDIFF` returns days (end minus start). These are MySQL functions; `EXTRACT` is standard SQL.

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

**`orders`**

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |
| 1004 | 1 | 2025-02-18 | Delivered |
| 1005 | 4 | 2025-03-07 | Cancelled |
| 1006 | 5 | 2025-03-15 | Delivered |
| 1007 | 2 | 2025-04-02 | Delivered |
| 1008 | 6 | 2025-04-22 | Delivered |
| 1009 | 1 | 2025-05-09 | Delivered |
| 1010 | 7 | 2025-05-30 | Pending |
| 1011 | 5 | 2025-06-14 | Delivered |
| 1012 | 3 | 2025-06-27 | Pending |

## 7. Examples, output and explanation

### Program 13: Current date and time

```sql
SELECT NOW() AS date_and_time, CURDATE() AS today, CURTIME() AS time_now;
```

*Output depends on when and where you run it; the values below are one sample run.*

| date_and_time | today | time_now |
|---|---|---|
| 2026-12-25 08:52:34 | 2026-12-25 | 8:52:34 |

**Explanation:** Depends on the server clock and time zone.

### Program 14: Parts of a date

```sql
SELECT DATE('2025-03-15 14:30:00') AS date_part, YEAR('2025-03-15') AS y, MONTH('2025-03-15') AS m, DAY('2025-03-15') AS d, EXTRACT(QUARTER FROM '2025-03-15') AS q;
```

**Expected output:**

| date_part | y | m | d | q |
|---|---|---|---|---|
| 2025-03-15 | 2025 | 3 | 15 | 1 |

**Explanation:** Splits a date into pieces.

### Program 15: DATEDIFF

```sql
SELECT employee_name, DATEDIFF('2025-01-01', hire_date) AS days_worked FROM employees ORDER BY days_worked DESC, employee_id LIMIT 4;
```

**Expected output:**

| employee_name | days_worked |
|---|---|
| Anita Rao | 2119 |
| Vikram Singh | 1682 |
| Rahul Sharma | 1280 |
| Meera Das | 1189 |

**Explanation:** A fixed date keeps the result repeatable.

### Program 16: DATE_ADD and DATE_SUB

```sql
SELECT order_id, order_date, DATE_ADD(order_date, INTERVAL 7 DAY) AS due_date, DATE_SUB(order_date, INTERVAL 1 MONTH) AS month_before FROM orders WHERE order_id<=1003 ORDER BY order_id;
```

**Expected output:**

| order_id | order_date | due_date | month_before |
|---|---|---|---|
| 1001 | 2025-01-12 | 2025-01-19 | 2024-12-12 |
| 1002 | 2025-01-25 | 2025-02-01 | 2024-12-25 |
| 1003 | 2025-02-03 | 2025-02-10 | 2025-01-03 |

**Explanation:** Adds or subtracts intervals.

### Program 17: Full years of service

```sql
SELECT employee_name, TIMESTAMPDIFF(YEAR, hire_date, '2025-01-01') AS years FROM employees ORDER BY years DESC, employee_id LIMIT 3;
```

**Expected output:**

| employee_name | years |
|---|---|
| Anita Rao | 5 |
| Vikram Singh | 4 |
| Rahul Sharma | 3 |

**Explanation:** `TIMESTAMPDIFF` counts complete units.

### Program 18: Formatting

```sql
SELECT DATE_FORMAT('2025-03-15','%d %b %Y') AS pretty, DATE_FORMAT('2025-03-15','%Y-%m') AS month_key;
```

**Expected output:**

| pretty | month_key |
|---|---|
| 15 Mar 2025 | 2025-03 |

**Explanation:** Useful for report labels.

## 8. Common mistakes

- `WHERE YEAR(order_date)=2025` cannot use an ordinary index; use a date range.

## 9. Interview questions

**Q. How to get the last day of a month?**  
`LAST_DAY(d)` in MySQL.

## 10. Practice problems

1. Orders placed in March 2025.

2. Employees hired in the month of January (any year).

3. Days between first and last order.


Solutions: [practice_queries/03_date_functions.sql](../practice_queries/03_date_functions.sql)
