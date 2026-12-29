# UNION, UNION ALL and Combining Multiple Queries

**Level:** Beginner  |  **Folder:** `10_Set_Operations`  |  [Examples](../examples/01_union_combining.sql) · [Practice](../practice_queries/01_union_combining.sql)

## 1. Introduction and definition

Set operations combine the **rows** of two or more queries.

## 2. Why do we use it?

To merge lists from different tables.

## 3. Real-world use

Combined contact lists, yearly archive plus current table.

## 4. Syntax

```sql
query1 UNION [ALL] query2 UNION [ALL] query3 ORDER BY col LIMIT n;
```

## 5. Syntax explained

One ORDER BY at the end sorts the whole result.

## Key comparisons and diagrams

| JOIN | UNION |
|---|---|
| combines columns | combines rows |
| needs a match condition | needs equal column count |

## 6. Sample tables

Load them first: see [DATABASE_SETUP_GUIDE](../../DATABASE_SETUP_GUIDE.md).

**`customers`**

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |
| 4 | Deepak Jain | deepak@example.com | Delhi | 2025-01-20 |
| 5 | Esha Retail | esha@example.com | Bengaluru | 2025-02-11 |
| 6 | Ganesh Rao | ganesh@example.com | Hyderabad | 2025-03-03 |
| 7 | Harini S | NULL | Chennai | 2025-03-28 |
| 8 | Imran Khan | imran@example.com | Pune | 2025-04-10 |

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

**`students`**

| student_id | student_name | city | age | admission_date |
|---|---|---|---|---|
| 1 | Aarav | Bengaluru | 21 | 2023-08-01 |
| 2 | Bhavya | Anantapur | 20 | 2023-08-01 |
| 3 | Charan | Hyderabad | 22 | 2022-08-01 |
| 4 | Deepika | Chennai | 21 | 2023-08-01 |
| 5 | Eshan | NULL | 23 | 2022-08-01 |
| 6 | Fathima | Bengaluru | 20 | 2024-08-01 |
| 7 | Gokul | Anantapur | 19 | 2024-08-01 |

## 7. Examples, output and explanation

### Program 01: Three sources

```sql
SELECT city, 'employee' AS source FROM employees WHERE city='Hyderabad'
UNION SELECT city, 'customer' FROM customers WHERE city='Hyderabad'
UNION SELECT city, 'student' FROM students WHERE city='Hyderabad'
ORDER BY source;
```

**Expected output:**

| city | source |
|---|---|
| Hyderabad | customer |
| Hyderabad | employee |
| Hyderabad | student |

**Explanation:** Rows differ by source, so none is removed.

### Program 02: Duplicate handling

```sql
SELECT 1 AS n UNION SELECT 1 UNION SELECT NULL UNION SELECT NULL ORDER BY n;
```

**Expected output:**

| n |
|---|
| NULL |
| 1 |

**Explanation:** Set operations treat two NULLs as duplicates.

### Program 03: LIMIT each part

```sql
(SELECT employee_name AS name FROM employees ORDER BY salary DESC, employee_id LIMIT 2)
UNION ALL
(SELECT student_name FROM students ORDER BY age DESC, student_id LIMIT 2)
ORDER BY name;
```

**Expected output:**

| name |
|---|
| Anita Rao |
| Charan |
| Eshan |
| Vikram Singh |

**Explanation:** Parentheses allow each part its own limit.

## 8. Common mistakes

- Putting ORDER BY inside one part without parentheses.

## 9. Interview questions

**Q. Are column names taken from the first or last query?**  
The first.

## 10. Practice problems

1. All names of students and customers, labelled.


Solutions: [practice_queries/01_union_combining.sql](../practice_queries/01_union_combining.sql)
