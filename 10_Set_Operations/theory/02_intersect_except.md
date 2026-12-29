# INTERSECT and EXCEPT

**Level:** Intermediate  |  **Folder:** `10_Set_Operations`  |  [Examples](../examples/02_intersect_except.sql) · [Practice](../practice_queries/02_intersect_except.sql)

## 1. Introduction and definition

`INTERSECT` returns rows in both results; `EXCEPT` returns rows in the first but not the second.

## 2. Why do we use it?

To compare two sets.

## 3. Real-world use

Cities where you have staff but no customers.

## 4. Syntax

```sql
query1 INTERSECT query2;
query1 EXCEPT query2;
```

## 5. Syntax explained

**Dialect support:** MySQL 8.0.31+ supports both (older versions do not). PostgreSQL and SQL Server support both; SQLite too. Oracle traditionally uses `MINUS`.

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

## 7. Examples, output and explanation

### Program 04: INTERSECT

```sql
SELECT city FROM employees INTERSECT SELECT city FROM customers ORDER BY city;
```

**Expected output:**

| city |
|---|
| Bengaluru |
| Chennai |
| Delhi |
| Hyderabad |
| Mumbai |

**Explanation:** Cities present in both.

### Program 05: EXCEPT

```sql
SELECT city FROM employees WHERE city IS NOT NULL EXCEPT SELECT city FROM customers ORDER BY city;
```

**Expected output:**

| city |
|---|
| Anantapur |

**Explanation:** Staff cities without customers.

### Program 06: Alternative for MySQL before 8.0.31

```sql
SELECT DISTINCT e.city FROM employees e WHERE EXISTS (SELECT 1 FROM customers c WHERE c.city=e.city) ORDER BY e.city;
```

**Expected output:**

| city |
|---|
| Bengaluru |
| Chennai |
| Delhi |
| Hyderabad |
| Mumbai |

**Explanation:** Same result as INTERSECT here. NULL handling differs in general.

## 8. Common mistakes

- Assuming order of EXCEPT does not matter.

## 9. Interview questions

**Q. EXCEPT vs NOT EXISTS?**  
EXCEPT removes duplicates and treats NULLs as equal; NOT EXISTS does neither by itself.

## 10. Practice problems

1. Customer cities without employees.

2. Cities shared by students and employees.


Solutions: [practice_queries/02_intersect_except.sql](../practice_queries/02_intersect_except.sql)
