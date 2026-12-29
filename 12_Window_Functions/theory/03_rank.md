# RANK()

**Level:** Advanced  |  **Folder:** `12_Window_Functions`  |  [Examples](../examples/03_rank.sql) · [Practice](../practice_queries/03_rank.sql)

## 1. Introduction and definition

Gives tied rows the same rank and leaves a gap afterwards (1,2,2,4).

## 2. Why do we use it?

Competition-style ranking.

## 3. Real-world use

Leaderboards, month-on-month reports, running balances, de-duplication.

## 4. Syntax

```sql
RANK() OVER (PARTITION BY g ORDER BY c DESC)
```

## 5. Syntax explained

Ties are decided only by the window ORDER BY columns.

## Key comparisons and diagrams

| salary | ROW_NUMBER | RANK | DENSE_RANK |
|---|---|---|---|
| 90 | 1 | 1 | 1 |
| 85 | 2 | 2 | 2 |
| 85 | 3 | 2 | 2 |
| 78 | 4 | 4 | 3 |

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

### Program 07: Rank salaries

```sql
SELECT employee_name, salary, RANK() OVER(ORDER BY salary DESC) AS rnk FROM employees ORDER BY rnk, employee_id;
```

**Expected output:**

| employee_name | salary | rnk |
|---|---|---|
| Anita Rao | 120000.00 | 1 |
| Vikram Singh | 90000.00 | 2 |
| Rahul Sharma | 85000.00 | 3 |
| Arjun Reddy | 85000.00 | 3 |
| Suresh Kumar | 78000.00 | 5 |
| Divya Menon | 72000.00 | 6 |
| Kamal Basha | 70000.00 | 7 |
| Priya Nair | 65000.00 | 8 |
| Meera Das | 60000.00 | 9 |
| Sneha Iyer | 55000.00 | 10 |
| Farhan Ali | 55000.00 | 10 |
| Neha Gupta | 50000.00 | 12 |

**Explanation:** Equal salaries share a rank.

### Program 08: Compare the three ranking functions

```sql
SELECT employee_name, salary, ROW_NUMBER() OVER(ORDER BY salary DESC, employee_id) AS row_no, RANK() OVER(ORDER BY salary DESC) AS rank_no, DENSE_RANK() OVER(ORDER BY salary DESC) AS dense_no FROM employees ORDER BY row_no;
```

**Expected output:**

| employee_name | salary | row_no | rank_no | dense_no |
|---|---|---|---|---|
| Anita Rao | 120000.00 | 1 | 1 | 1 |
| Vikram Singh | 90000.00 | 2 | 2 | 2 |
| Rahul Sharma | 85000.00 | 3 | 3 | 3 |
| Arjun Reddy | 85000.00 | 4 | 3 | 3 |
| Suresh Kumar | 78000.00 | 5 | 5 | 4 |
| Divya Menon | 72000.00 | 6 | 6 | 5 |
| Kamal Basha | 70000.00 | 7 | 7 | 6 |
| Priya Nair | 65000.00 | 8 | 8 | 7 |
| Meera Das | 60000.00 | 9 | 9 | 8 |
| Sneha Iyer | 55000.00 | 10 | 10 | 9 |
| Farhan Ali | 55000.00 | 11 | 10 | 9 |
| Neha Gupta | 50000.00 | 12 | 12 | 10 |

**Explanation:** Shows the difference on ties.

### Program 09: Ranking within departments

```sql
SELECT department_id, employee_name, salary, RANK() OVER(PARTITION BY department_id ORDER BY salary DESC) AS rnk FROM employees ORDER BY department_id, rnk, employee_id;
```

**Expected output:**

| department_id | employee_name | salary | rnk |
|---|---|---|---|
| NULL | Neha Gupta | 50000.00 | 1 |
| 1 | Anita Rao | 120000.00 | 1 |
| 1 | Rahul Sharma | 85000.00 | 2 |
| 1 | Arjun Reddy | 85000.00 | 2 |
| 1 | Suresh Kumar | 78000.00 | 4 |
| 2 | Divya Menon | 72000.00 | 1 |
| 2 | Kamal Basha | 70000.00 | 2 |
| 2 | Priya Nair | 65000.00 | 3 |
| 3 | Vikram Singh | 90000.00 | 1 |
| 3 | Sneha Iyer | 55000.00 | 2 |
| 3 | Farhan Ali | 55000.00 | 2 |
| 4 | Meera Das | 60000.00 | 1 |

**Explanation:** Ranking restarts per department.

## 8. Common mistakes

- Filtering on a window result in `WHERE`; wrap it in a CTE first.

## 9. Interview questions

**Q. When would you use this?**  
Competition-style ranking.

## 10. Practice problems

1. Rank products by price with RANK().

2. Rank enrollments by marks (graded only).

3. Rank students inside each course.

4. Employees holding rank 2 in salary.

5. Rank departments by payroll.


Solutions: [practice_queries/03_rank.sql](../practice_queries/03_rank.sql)
