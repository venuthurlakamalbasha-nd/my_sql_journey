# Logical Operators: AND, OR, NOT

**Level:** Beginner  |  **Folder:** `04_SQL_Operators`  |  [Examples](../examples/02_logical.sql) · [Practice](../practice_queries/02_logical.sql)

## 1. Introduction and definition

`AND` needs both conditions, `OR` needs at least one, `NOT` reverses a condition.

## 2. Why do we use it?

Real questions have several conditions.

## 3. Real-world use

"Engineers in Bengaluru earning above 80,000."

## 4. Syntax

```sql
WHERE a AND (b OR c) AND NOT d
```

## 5. Syntax explained

Precedence is NOT, then AND, then OR. Use parentheses.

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

### Program 07: AND

```sql
SELECT employee_name FROM employees WHERE department_id = 1 AND salary > 80000 ORDER BY employee_id;
```

**Expected output:**

| employee_name |
|---|
| Anita Rao |
| Rahul Sharma |
| Arjun Reddy |

**Explanation:** Both must be true.

### Program 08: OR

```sql
SELECT employee_name, city FROM employees WHERE city = 'Mumbai' OR city = 'Chennai' ORDER BY employee_id;
```

**Expected output:**

| employee_name | city |
|---|---|
| Vikram Singh | Mumbai |
| Sneha Iyer | Chennai |
| Farhan Ali | Mumbai |
| Suresh Kumar | Chennai |

**Explanation:** Either city.

### Program 09: NOT

```sql
SELECT employee_name, department_id FROM employees WHERE NOT department_id = 1 ORDER BY employee_id;
```

**Expected output:**

| employee_name | department_id |
|---|---|
| Kamal Basha | 2 |
| Priya Nair | 2 |
| Vikram Singh | 3 |
| Sneha Iyer | 3 |
| Meera Das | 4 |
| Farhan Ali | 3 |
| Divya Menon | 2 |

**Explanation:** The employee with NULL department is also excluded, because NOT unknown is unknown.

### Program 10: Without parentheses

```sql
SELECT employee_name, department_id, salary FROM employees WHERE department_id = 1 OR department_id = 3 AND salary > 80000 ORDER BY employee_id;
```

**Expected output:**

| employee_name | department_id | salary |
|---|---|---|
| Anita Rao | 1 | 120000.00 |
| Rahul Sharma | 1 | 85000.00 |
| Vikram Singh | 3 | 90000.00 |
| Arjun Reddy | 1 | 85000.00 |
| Suresh Kumar | 1 | 78000.00 |

**Explanation:** AND binds first, so every department 1 row is returned.

### Program 11: With parentheses

```sql
SELECT employee_name, department_id, salary FROM employees WHERE (department_id = 1 OR department_id = 3) AND salary > 80000 ORDER BY employee_id;
```

**Expected output:**

| employee_name | department_id | salary |
|---|---|---|
| Anita Rao | 1 | 120000.00 |
| Rahul Sharma | 1 | 85000.00 |
| Vikram Singh | 3 | 90000.00 |
| Arjun Reddy | 1 | 85000.00 |

**Explanation:** Now the salary rule applies to both departments.

## 8. Common mistakes

- Mixing AND and OR without parentheses.

## 9. Interview questions

**Q. Which has higher precedence, AND or OR?**  
AND.

## 10. Practice problems

1. Department 2 employees earning at least 70000.

2. Employees from Delhi or Mumbai.

3. Not from Bengaluru (include unknown city).

4. Hired after 2022 and earning below 60000.

5. Department 1 or 2, but not from Bengaluru.


Solutions: [practice_queries/02_logical.sql](../practice_queries/02_logical.sql)
