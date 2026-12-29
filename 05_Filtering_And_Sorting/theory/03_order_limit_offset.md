# ORDER BY, ASC, DESC, LIMIT and OFFSET

**Level:** Beginner  |  **Folder:** `05_Filtering_And_Sorting`  |  [Examples](../examples/03_order_limit_offset.sql) · [Practice](../practice_queries/03_order_limit_offset.sql)

## 1. Introduction and definition

`ORDER BY` sorts results (`ASC` default, `DESC` reversed). `LIMIT` restricts the number of rows; `OFFSET` skips rows first.

## 2. Why do we use it?

Top-N lists and pagination.

## 3. Real-world use

Page 2 of search results, best sellers.

## 4. Syntax

```sql
SELECT cols FROM t ORDER BY c1 DESC, c2 ASC LIMIT n OFFSET m;
```

## 5. Syntax explained

`LIMIT ... OFFSET` works in MySQL, PostgreSQL and SQLite. SQL Server uses `TOP` or `OFFSET ... FETCH`.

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

### Program 10: Sort by two columns

```sql
SELECT employee_name, department_id, salary FROM employees ORDER BY department_id ASC, salary DESC, employee_name;
```

**Expected output:**

| employee_name | department_id | salary |
|---|---|---|
| Neha Gupta | NULL | 50000.00 |
| Anita Rao | 1 | 120000.00 |
| Arjun Reddy | 1 | 85000.00 |
| Rahul Sharma | 1 | 85000.00 |
| Suresh Kumar | 1 | 78000.00 |
| Divya Menon | 2 | 72000.00 |
| Kamal Basha | 2 | 70000.00 |
| Priya Nair | 2 | 65000.00 |
| Vikram Singh | 3 | 90000.00 |
| Farhan Ali | 3 | 55000.00 |
| Sneha Iyer | 3 | 55000.00 |
| Meera Das | 4 | 60000.00 |

**Explanation:** Department first, then highest salary. NULL sorts first in MySQL ascending order.

### Program 11: NULLs last

```sql
SELECT employee_name, city FROM employees ORDER BY city IS NULL, city, employee_name;
```

**Expected output:**

| employee_name | city |
|---|---|
| Kamal Basha | Anantapur |
| Anita Rao | Bengaluru |
| Divya Menon | Bengaluru |
| Rahul Sharma | Bengaluru |
| Sneha Iyer | Chennai |
| Suresh Kumar | Chennai |
| Neha Gupta | Delhi |
| Arjun Reddy | Hyderabad |
| Priya Nair | Hyderabad |
| Farhan Ali | Mumbai |
| Vikram Singh | Mumbai |
| Meera Das | NULL |

**Explanation:** `city IS NULL` is 0 or 1, so NULL rows go to the end.

### Program 12: Top 3

```sql
SELECT employee_name, salary FROM employees ORDER BY salary DESC, employee_id LIMIT 3;
```

**Expected output:**

| employee_name | salary |
|---|---|
| Anita Rao | 120000.00 |
| Vikram Singh | 90000.00 |
| Rahul Sharma | 85000.00 |

**Explanation:** The three highest salaries.

### Program 13: Second page

```sql
SELECT employee_id, employee_name FROM employees ORDER BY employee_id LIMIT 4 OFFSET 4;
```

**Expected output:**

| employee_id | employee_name |
|---|---|
| 5 | Vikram Singh |
| 6 | Sneha Iyer |
| 7 | Arjun Reddy |
| 8 | Meera Das |

**Explanation:** Rows 5 to 8.

## 8. Common mistakes

- `LIMIT` without `ORDER BY` returns arbitrary rows.

## 9. Interview questions

**Q. How do you paginate page p with size s?**  
`LIMIT s OFFSET (p-1)*s`; for very large offsets, filter on the last seen key instead.

## 10. Practice problems

1. Most recently hired employee.

2. Second highest salary row.

3. Three earliest hires.


Solutions: [practice_queries/03_order_limit_offset.sql](../practice_queries/03_order_limit_offset.sql)
