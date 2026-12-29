# Running Total, Moving Average and Top N per Group

**Level:** Advanced  |  **Folder:** `12_Window_Functions`  |  [Examples](../examples/13_running_moving_topn.sql) · [Practice](../practice_queries/13_running_moving_topn.sql)

## 1. Introduction and definition

Frames select which neighbouring rows are included.

## 2. Why do we use it?

Trend analysis and leaderboards.

## 3. Real-world use

Leaderboards, month-on-month reports, running balances, de-duplication.

## 4. Syntax

```sql
SUM(x) OVER (ORDER BY d ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
AVG(x) OVER (ORDER BY d ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)
```

## 5. Syntax explained

`ROWS` counts physical rows; `RANGE` groups peers with equal ORDER BY values.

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

### Program 37: Running revenue

```sql
WITH m AS (SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS mth, SUM(i.quantity*i.unit_price) AS revenue FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY mth)
SELECT mth, revenue, SUM(revenue) OVER(ORDER BY mth ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total FROM m ORDER BY mth;
```

**Expected output:**

| mth | revenue | running_total |
|---|---|---|
| 2025-01 | 86200.00 | 86200.00 |
| 2025-02 | 11500.00 | 97700.00 |
| 2025-03 | 108000.00 | 205700.00 |
| 2025-04 | 49100.00 | 254800.00 |
| 2025-05 | 55000.00 | 309800.00 |
| 2025-06 | 9300.00 | 319100.00 |

**Explanation:** Cumulative sum.

### Program 38: 3-month moving average

```sql
WITH m AS (SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS mth, SUM(i.quantity*i.unit_price) AS revenue FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY mth)
SELECT mth, revenue, ROUND(AVG(revenue) OVER(ORDER BY mth ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2) AS moving_avg FROM m ORDER BY mth;
```

**Expected output:**

| mth | revenue | moving_avg |
|---|---|---|
| 2025-01 | 86200.00 | 86200.00 |
| 2025-02 | 11500.00 | 48850.00 |
| 2025-03 | 108000.00 | 68566.67 |
| 2025-04 | 49100.00 | 56200.00 |
| 2025-05 | 55000.00 | 70700.00 |
| 2025-06 | 9300.00 | 37800.00 |

**Explanation:** The first two rows average fewer months.

### Program 39: Top 2 salaries per department

```sql
WITH r AS (SELECT department_id, employee_name, salary, DENSE_RANK() OVER(PARTITION BY department_id ORDER BY salary DESC) AS rnk FROM employees)
SELECT * FROM r WHERE rnk<=2 ORDER BY department_id, rnk, employee_name;
```

**Expected output:**

| department_id | employee_name | salary | rnk |
|---|---|---|---|
| NULL | Neha Gupta | 50000.00 | 1 |
| 1 | Anita Rao | 120000.00 | 1 |
| 1 | Arjun Reddy | 85000.00 | 2 |
| 1 | Rahul Sharma | 85000.00 | 2 |
| 2 | Divya Menon | 72000.00 | 1 |
| 2 | Kamal Basha | 70000.00 | 2 |
| 3 | Vikram Singh | 90000.00 | 1 |
| 3 | Farhan Ali | 55000.00 | 2 |
| 3 | Sneha Iyer | 55000.00 | 2 |
| 4 | Meera Das | 60000.00 | 1 |

**Explanation:** Keeps ties.

## 8. Common mistakes

- Filtering on a window result in `WHERE`; wrap it in a CTE first.

## 9. Interview questions

**Q. When would you use this?**  
Trend analysis and leaderboards.

## 10. Practice problems

1. Running payroll by hire date.

2. Top 2 costliest products per category.


Solutions: [practice_queries/13_running_moving_topn.sql](../practice_queries/13_running_moving_topn.sql)
