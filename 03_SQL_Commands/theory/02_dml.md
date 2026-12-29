# DML: INSERT, UPDATE, DELETE

**Level:** Beginner  |  **Folder:** `03_SQL_Commands`  |  [Examples](../examples/02_dml.sql) · [Practice](../practice_queries/02_dml.sql)

## 1. Introduction and definition

**Data Manipulation Language** adds, changes and removes rows.

## 2. Why do we use it?

Applications constantly record and correct data.

## 3. Real-world use

Registering a user, giving a raise, removing a cancelled booking.

## 4. Syntax

```sql
INSERT INTO t (cols) VALUES (...), (...);
UPDATE t SET col = value WHERE condition;
DELETE FROM t WHERE condition;
```

## 5. Syntax explained

`WHERE` chooses the rows. Without it, every row is affected. `ON DUPLICATE KEY UPDATE` is MySQL-specific.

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

### Program 05: INSERT several rows and copy rows

```sql
DROP TABLE IF EXISTS demo_staff;
CREATE TABLE demo_staff (employee_id INT PRIMARY KEY, employee_name VARCHAR(50), salary DECIMAL(10,2));
INSERT INTO demo_staff (employee_id, employee_name, salary) SELECT employee_id, employee_name, salary FROM employees WHERE department_id = 1;
INSERT INTO demo_staff VALUES (50,'New Joiner',40000);
SELECT * FROM demo_staff ORDER BY employee_id;
```

**Expected output:**

| employee_id | employee_name | salary |
|---|---|---|
| 1 | Anita Rao | 120000.00 |
| 2 | Rahul Sharma | 85000.00 |
| 7 | Arjun Reddy | 85000.00 |
| 11 | Suresh Kumar | 78000.00 |
| 50 | New Joiner | 40000.00 |

**Explanation:** `INSERT ... SELECT` copies rows; `VALUES` adds typed rows.

### Program 06: UPDATE with a condition

```sql
UPDATE demo_staff SET salary = salary * 1.10 WHERE salary < 80000;
SELECT * FROM demo_staff ORDER BY employee_id;
```

**Expected output:**

| employee_id | employee_name | salary |
|---|---|---|
| 1 | Anita Rao | 120000.00 |
| 2 | Rahul Sharma | 85000.00 |
| 7 | Arjun Reddy | 85000.00 |
| 11 | Suresh Kumar | 85800.00 |
| 50 | New Joiner | 44000.00 |

**Explanation:** Only rows under 80000 get a 10% raise. (Run the previous program first.)

### Program 07: DELETE with a condition

```sql
DELETE FROM demo_staff WHERE employee_id = 50;
SELECT COUNT(*) AS remaining FROM demo_staff;
```

**Expected output:**

| remaining |
|---|
| 4 |

**Explanation:** One row is removed.

### Program 08: Upsert (MySQL)

```sql
INSERT INTO demo_staff VALUES (1,'Anita Rao',130000) AS new
ON DUPLICATE KEY UPDATE salary = new.salary;
SELECT * FROM demo_staff WHERE employee_id = 1;
DROP TABLE demo_staff;
```

**Expected output:**

| employee_id | employee_name | salary |
|---|---|---|
| 1 | Anita Rao | 130000.00 |

**Explanation:** The key exists, so the row is updated instead of inserted (MySQL 8.0.19+ alias syntax).

## 8. Common mistakes

- `UPDATE` or `DELETE` without `WHERE`.
- Relying on column order in `INSERT` without listing columns.

## 9. Interview questions

**Q. How do you safely run a risky UPDATE?**  
SELECT with the same WHERE first, then update inside a transaction and verify before COMMIT.

## 10. Practice problems

1. Copy departments to demo_dept, rename 'Sales' to 'Sales and Marketing', show it, drop.


Solutions: [practice_queries/02_dml.sql](../practice_queries/02_dml.sql)
