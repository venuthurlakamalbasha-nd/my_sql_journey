# SELECT, DISTINCT and Aliases

**Level:** Beginner  |  **Folder:** `05_Filtering_And_Sorting`  |  [Examples](../examples/01_select_distinct_alias.sql) · [Practice](../practice_queries/01_select_distinct_alias.sql)

## 1. Introduction and definition

`DISTINCT` removes duplicate rows from the result. An **alias** (`AS`) renames a column or table for the query.

## 2. Why do we use it?

Cleaner output and shorter queries.

## 3. Real-world use

List of cities served, report headings.

## 4. Syntax

```sql
SELECT DISTINCT col1, col2 FROM table_name AS t;
SELECT col AS "Friendly Name" FROM table_name;
```

## 5. Syntax explained

`DISTINCT` applies to the whole selected row, not only the first column.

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

### Program 01: Distinct cities

```sql
SELECT DISTINCT city FROM employees ORDER BY city;
```

**Expected output:**

| city |
|---|
| NULL |
| Anantapur |
| Bengaluru |
| Chennai |
| Delhi |
| Hyderabad |
| Mumbai |

**Explanation:** NULL appears once; MySQL sorts it first in ascending order.

### Program 02: Distinct combinations

```sql
SELECT DISTINCT department_id, city FROM employees ORDER BY department_id, city;
```

**Expected output:**

| department_id | city |
|---|---|
| NULL | Delhi |
| 1 | Bengaluru |
| 1 | Chennai |
| 1 | Hyderabad |
| 2 | Anantapur |
| 2 | Bengaluru |
| 2 | Hyderabad |
| 3 | Chennai |
| 3 | Mumbai |
| 4 | NULL |

**Explanation:** Each unique pair once.

### Program 03: Column alias

```sql
SELECT student_name AS "Student Name", age AS "Age (years)" FROM students ORDER BY student_id;
```

**Expected output:**

| Student Name | Age (years) |
|---|---|
| Aarav | 21 |
| Bhavya | 20 |
| Charan | 22 |
| Deepika | 21 |
| Eshan | 23 |
| Fathima | 20 |
| Gokul | 19 |

**Explanation:** Quote aliases that contain spaces.

### Program 04: Table alias

```sql
SELECT s.student_name, s.city FROM students AS s WHERE s.age > 21 ORDER BY s.student_id;
```

**Expected output:**

| student_name | city |
|---|---|
| Charan | Hyderabad |
| Eshan | NULL |

**Explanation:** `s` stands for `students` inside this query.

## 8. Common mistakes

- Writing `DISTINCT(col1), col2` and expecting only col1 to be unique.

## 9. Interview questions

**Q. Can ORDER BY use a column alias?**  
Yes, because ORDER BY runs after SELECT. WHERE cannot.

## 10. Practice problems

1. Distinct student cities.

2. Employee names labelled 'Name'.

3. Distinct job-holding departments.


Solutions: [practice_queries/01_select_distinct_alias.sql](../practice_queries/01_select_distinct_alias.sql)
