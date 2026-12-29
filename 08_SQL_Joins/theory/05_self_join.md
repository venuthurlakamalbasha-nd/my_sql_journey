# SELF JOIN

**Level:** Intermediate  |  **Folder:** `08_SQL_Joins`  |  [Examples](../examples/05_self_join.sql) · [Practice](../practice_queries/05_self_join.sql)

## 1. Introduction and definition

A table joined with itself using two aliases.

## 2. Why do we use it?

For relationships inside one table.

## 3. Real-world use

Employee and manager, category and parent category.

## 4. Syntax

```sql
SELECT a.col, b.col FROM t a JOIN t b ON a.parent_id = b.id;
```

## 5. Syntax explained

The aliases act as two copies. The syntax is an ordinary join; only the tables are the same.

## Key comparisons and diagrams

```text
employees e (staff)  --manager_id-->  employees m (manager)
```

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

### Program 13: Employee and manager

```sql
SELECT e.employee_name, m.employee_name AS manager FROM employees e LEFT JOIN employees m ON m.employee_id=e.manager_id ORDER BY e.employee_id;
```

**Expected output:**

| employee_name | manager |
|---|---|
| Anita Rao | NULL |
| Rahul Sharma | Anita Rao |
| Kamal Basha | Anita Rao |
| Priya Nair | Kamal Basha |
| Vikram Singh | Anita Rao |
| Sneha Iyer | Vikram Singh |
| Arjun Reddy | Rahul Sharma |
| Meera Das | Anita Rao |
| Farhan Ali | Vikram Singh |
| Divya Menon | Kamal Basha |
| Suresh Kumar | Rahul Sharma |
| Neha Gupta | Anita Rao |

**Explanation:** The top manager has NULL.

### Program 14: Earning more than the manager

```sql
SELECT e.employee_name, e.salary, m.employee_name AS manager, m.salary AS manager_salary FROM employees e JOIN employees m ON m.employee_id=e.manager_id WHERE e.salary>m.salary ORDER BY e.employee_id;
```

**Expected output:**

| employee_name | salary | manager | manager_salary |
|---|---|---|---|
| Divya Menon | 72000.00 | Kamal Basha | 70000.00 |

**Explanation:** A classic interview question.

### Program 15: Pairs in the same city

```sql
SELECT a.employee_name AS first_person, b.employee_name AS second_person, a.city FROM employees a JOIN employees b ON a.city=b.city AND a.employee_id<b.employee_id ORDER BY a.city, a.employee_id, b.employee_id;
```

**Expected output:**

| first_person | second_person | city |
|---|---|---|
| Anita Rao | Rahul Sharma | Bengaluru |
| Anita Rao | Divya Menon | Bengaluru |
| Rahul Sharma | Divya Menon | Bengaluru |
| Sneha Iyer | Suresh Kumar | Chennai |
| Priya Nair | Arjun Reddy | Hyderabad |
| Vikram Singh | Farhan Ali | Mumbai |

**Explanation:** `<` avoids self-pairs and mirrored duplicates.

## 8. Common mistakes

- Using `<>` and getting each pair twice.

## 9. Interview questions

**Q. SELF JOIN vs normal join?**  
Only that both sides are the same table.

## 10. Practice problems

1. Number of direct reports per manager.

2. Staff hired before their manager.


Solutions: [practice_queries/05_self_join.sql](../practice_queries/05_self_join.sql)
