# Recursive CTE

**Level:** Advanced  |  **Folder:** `11_CTE`  |  [Examples](../examples/03_recursive_cte.sql) · [Practice](../practice_queries/03_recursive_cte.sql)

## 1. Introduction and definition

A CTE that refers to itself: an anchor query plus a recursive query.

## 2. Why do we use it?

For hierarchies and sequences.

## 3. Real-world use

Organisation charts, category trees, calendars.

## 4. Syntax

```sql
WITH RECURSIVE name AS (
    anchor_query
    UNION ALL
    recursive_query_referencing_name
)
SELECT * FROM name;
```

## 5. Syntax explained

Recursion stops when the recursive part returns no rows. MySQL limits depth with `cte_max_recursion_depth` (default 1000). SQL Server omits the word `RECURSIVE`.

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

### Program 07: Number series

```sql
WITH RECURSIVE n AS (SELECT 1 AS x UNION ALL SELECT x+1 FROM n WHERE x < 5)
SELECT x FROM n ORDER BY x;
```

**Expected output:**

| x |
|---|
| 1 |
| 2 |
| 3 |
| 4 |
| 5 |

**Explanation:** Generates 1 to 5.

### Program 08: Organisation chart

```sql
WITH RECURSIVE org AS (
    SELECT employee_id, employee_name, 1 AS level_no, CAST(employee_name AS CHAR(200)) AS path FROM employees WHERE manager_id IS NULL
    UNION ALL
    SELECT e.employee_id, e.employee_name, o.level_no+1, CONCAT(o.path,' > ',e.employee_name) FROM employees e JOIN org o ON e.manager_id=o.employee_id
)
SELECT level_no, path FROM org ORDER BY path;
```

**Expected output:**

| level_no | path |
|---|---|
| 1 | Anita Rao |
| 2 | Anita Rao > Kamal Basha |
| 3 | Anita Rao > Kamal Basha > Divya Menon |
| 3 | Anita Rao > Kamal Basha > Priya Nair |
| 2 | Anita Rao > Meera Das |
| 2 | Anita Rao > Neha Gupta |
| 2 | Anita Rao > Rahul Sharma |
| 3 | Anita Rao > Rahul Sharma > Arjun Reddy |
| 3 | Anita Rao > Rahul Sharma > Suresh Kumar |
| 2 | Anita Rao > Vikram Singh |
| 3 | Anita Rao > Vikram Singh > Farhan Ali |
| 3 | Anita Rao > Vikram Singh > Sneha Iyer |

**Explanation:** Walks from the top manager downwards. The CAST makes the path column wide enough.

### Program 09: Calendar with zero-filled months

```sql
WITH RECURSIVE months AS (SELECT DATE('2025-01-01') AS m UNION ALL SELECT DATE_ADD(m, INTERVAL 1 MONTH) FROM months WHERE m < '2025-08-01')
SELECT DATE_FORMAT(months.m,'%Y-%m') AS month_key, COUNT(o.order_id) AS orders_count FROM months LEFT JOIN orders o ON o.order_date >= months.m AND o.order_date < DATE_ADD(months.m, INTERVAL 1 MONTH) GROUP BY months.m ORDER BY months.m;
```

**Expected output:**

| month_key | orders_count |
|---|---|
| 2025-01 | 2 |
| 2025-02 | 2 |
| 2025-03 | 2 |
| 2025-04 | 2 |
| 2025-05 | 2 |
| 2025-06 | 2 |
| 2025-07 | 0 |
| 2025-08 | 0 |

**Explanation:** Months with no orders show 0.

## 8. Common mistakes

- No stopping condition, causing error 3636.

## 9. Interview questions

**Q. What are the two parts of a recursive CTE?**  
The anchor member and the recursive member.

## 10. Practice problems

1. All reports under Anita's manager id 3 (direct and indirect).

2. Factorials of 1 to 5.

3. Dates of the first week of 2025.


Solutions: [practice_queries/03_recursive_cte.sql](../practice_queries/03_recursive_cte.sql)
