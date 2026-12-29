# NTILE()

**Level:** Advanced  |  **Folder:** `12_Window_Functions`  |  [Examples](../examples/05_ntile.sql) · [Practice](../practice_queries/05_ntile.sql)

## 1. Introduction and definition

Splits ordered rows into n nearly equal buckets.

## 2. Why do we use it?

Quartiles and segmentation.

## 3. Real-world use

Leaderboards, month-on-month reports, running balances, de-duplication.

## 4. Syntax

```sql
NTILE(n) OVER (ORDER BY c)
```

## 5. Syntax explained

When rows do not divide evenly, earlier buckets get one extra row.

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

### Program 13: Salary quartiles

```sql
SELECT employee_name, salary, NTILE(4) OVER(ORDER BY salary DESC, employee_id) AS quartile FROM employees ORDER BY quartile, salary DESC, employee_id;
```

**Expected output:**

| employee_name | salary | quartile |
|---|---|---|
| Anita Rao | 120000.00 | 1 |
| Vikram Singh | 90000.00 | 1 |
| Rahul Sharma | 85000.00 | 1 |
| Arjun Reddy | 85000.00 | 2 |
| Suresh Kumar | 78000.00 | 2 |
| Divya Menon | 72000.00 | 2 |
| Kamal Basha | 70000.00 | 3 |
| Priya Nair | 65000.00 | 3 |
| Meera Das | 60000.00 | 3 |
| Sneha Iyer | 55000.00 | 4 |
| Farhan Ali | 55000.00 | 4 |
| Neha Gupta | 50000.00 | 4 |

**Explanation:** 12 rows make 4 groups of 3.

### Program 14: Uneven buckets

```sql
SELECT product_name, NTILE(3) OVER(ORDER BY price) AS bucket FROM products ORDER BY price;
```

**Expected output:**

| product_name | bucket |
|---|---|
| Notebook | 1 |
| Pen Pack | 1 |
| Mouse | 1 |
| Keyboard | 2 |
| Office Chair | 2 |
| Desk | 2 |
| Monitor | 3 |
| Laptop | 3 |

**Explanation:** 8 rows become 3, 3, 2.

### Program 15: Bucket summary

```sql
WITH q AS (SELECT salary, NTILE(3) OVER(ORDER BY salary, employee_id) AS t FROM employees) SELECT t, MIN(salary) AS low, MAX(salary) AS high, COUNT(*) AS n FROM q GROUP BY t ORDER BY t;
```

**Expected output:**

| t | low | high | n |
|---|---|---|---|
| 1 | 50000.00 | 60000.00 | 4 |
| 2 | 65000.00 | 78000.00 | 4 |
| 3 | 85000.00 | 120000.00 | 4 |

**Explanation:** Range of each tier.

## 8. Common mistakes

- Filtering on a window result in `WHERE`; wrap it in a CTE first.

## 9. Interview questions

**Q. When would you use this?**  
Quartiles and segmentation.

## 10. Practice problems

1. Split students into 2 groups by age.

2. Top quartile earners.

3. Two halves per department by salary.

4. Orders in three periods.

5. Product price terciles.


Solutions: [practice_queries/05_ntile.sql](../practice_queries/05_ntile.sql)
