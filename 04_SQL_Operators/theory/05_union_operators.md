# UNION and UNION ALL Operators

**Level:** Beginner  |  **Folder:** `04_SQL_Operators`  |  [Examples](../examples/05_union_operators.sql) · [Practice](../practice_queries/05_union_operators.sql)

## 1. Introduction and definition

`UNION` stacks results and removes duplicate rows; `UNION ALL` keeps them.

## 2. Why do we use it?

To combine similar lists from different places.

## 3. Real-world use

One mailing list from employees and customers.

## 4. Syntax

```sql
SELECT a FROM t1 UNION [ALL] SELECT a FROM t2 ORDER BY a;
```

## 5. Syntax explained

Both queries need the same number of columns with compatible types. Names come from the first query. More in folder `10_Set_Operations`.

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

### Program 24: UNION

```sql
SELECT city FROM employees WHERE city IS NOT NULL UNION SELECT city FROM customers ORDER BY city;
```

**Expected output:**

| city |
|---|
| Anantapur |
| Bengaluru |
| Chennai |
| Delhi |
| Hyderabad |
| Mumbai |
| Pune |

**Explanation:** Each city appears once.

### Program 25: UNION ALL count

```sql
SELECT COUNT(*) AS all_rows FROM (SELECT city FROM employees UNION ALL SELECT city FROM customers) AS t;
```

**Expected output:**

| all_rows |
|---|
| 20 |

**Explanation:** Every row is kept.

### Program 26: Label the source

```sql
SELECT employee_name AS name, 'employee' AS type FROM employees WHERE city='Chennai'
UNION ALL
SELECT customer_name, 'customer' FROM customers WHERE city='Chennai'
ORDER BY type, name;
```

**Expected output:**

| name | type |
|---|---|
| Chitra Mart | customer |
| Harini S | customer |
| Sneha Iyer | employee |
| Suresh Kumar | employee |

**Explanation:** A constant column records where each row came from.

### Program 27: UNION removes duplicates within one side too

```sql
SELECT department_id FROM employees WHERE department_id=1 UNION SELECT 1 ORDER BY department_id;
```

**Expected output:**

| department_id |
|---|
| 1 |

**Explanation:** Many rows collapse to one.

### Program 28: Column count mismatch

```sql
SELECT employee_name, city FROM employees UNION SELECT city FROM customers;
```

**Actual error:**

```text
ERROR 1222: The used SELECT statements have a different number of columns
```

**Explanation:** Both sides must have the same number of columns.

## 8. Common mistakes

- Using `UNION` when duplicates matter (for example when summing).

## 9. Interview questions

**Q. Which is faster?**  
UNION ALL, because it skips duplicate removal.

## 10. Practice problems

1. All distinct names of cities of students and customers.

2. Departments locations and employee cities without duplicates.

3. Count rows of UNION of employee and customer cities.


Solutions: [practice_queries/05_union_operators.sql](../practice_queries/05_union_operators.sql)
