# RIGHT JOIN

**Level:** Beginner  |  **Folder:** `08_SQL_Joins`  |  [Examples](../examples/03_right_join.sql) · [Practice](../practice_queries/03_right_join.sql)

## 1. Introduction and definition

Returns all rows of the right table, plus matches from the left.

## 2. Why do we use it?

It is the mirror of LEFT JOIN.

## 3. Real-world use

Rarely needed; most teams rewrite it as LEFT JOIN for readability.

## 4. Syntax

```sql
SELECT cols FROM a RIGHT JOIN b ON a.key = b.key;
```

## 5. Syntax explained

`a RIGHT JOIN b` returns the same rows as `b LEFT JOIN a`.

## Key comparisons and diagrams

```text
 (    (#####)####)     all of B, plus matching A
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

**`departments`**

| department_id | department_name | location |
|---|---|---|
| 1 | Engineering | Bengaluru |
| 2 | Data Analytics | Hyderabad |
| 3 | Sales | Mumbai |
| 4 | Human Resources | Chennai |
| 5 | Legal | Delhi |

## 7. Examples, output and explanation

### Program 07: All departments via RIGHT JOIN

```sql
SELECT e.employee_name, d.department_name FROM employees e RIGHT JOIN departments d ON d.department_id=e.department_id WHERE d.department_id>=3 ORDER BY d.department_id, e.employee_id;
```

**Expected output:**

| employee_name | department_name |
|---|---|
| Vikram Singh | Sales |
| Sneha Iyer | Sales |
| Farhan Ali | Sales |
| Meera Das | Human Resources |
| NULL | Legal |

**Explanation:** Legal is kept.

### Program 08: The same as a LEFT JOIN

```sql
SELECT e.employee_name, d.department_name FROM departments d LEFT JOIN employees e ON d.department_id=e.department_id WHERE d.department_id>=3 ORDER BY d.department_id, e.employee_id;
```

**Expected output:**

| employee_name | department_name |
|---|---|
| Vikram Singh | Sales |
| Sneha Iyer | Sales |
| Farhan Ali | Sales |
| Meera Das | Human Resources |
| NULL | Legal |

**Explanation:** Identical output with table order swapped.

### Program 09: Courses and enrollments

```sql
SELECT s.student_name, c.course_name FROM enrollments en JOIN students s USING(student_id) RIGHT JOIN courses c ON c.course_id=en.course_id WHERE c.course_id=4 ORDER BY c.course_id, s.student_name;
```

**Expected output:**

| student_name | course_name |
|---|---|
| NULL | Machine Learning |

**Explanation:** A course nobody takes still appears.

## 8. Common mistakes

- Mixing LEFT and RIGHT joins in one query.

## 9. Interview questions

**Q. LEFT JOIN vs RIGHT JOIN?**  
Only which side is preserved.

## 10. Practice problems

1. Every customer via RIGHT JOIN with order counts.


Solutions: [practice_queries/03_right_join.sql](../practice_queries/03_right_join.sql)
