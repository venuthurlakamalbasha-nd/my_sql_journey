# WHERE, Multiple Conditions, Pattern Matching and NULL Handling

**Level:** Beginner  |  **Folder:** `05_Filtering_And_Sorting`  |  [Examples](../examples/02_where_conditions.sql) · [Practice](../practice_queries/02_where_conditions.sql)

## 1. Introduction and definition

`WHERE` keeps only rows for which the condition is true.

## 2. Why do we use it?

You rarely need the whole table.

## 3. Real-world use

Students of one city, orders of one day.

## 4. Syntax

```sql
SELECT cols FROM t WHERE condition1 AND (condition2 OR condition3);
```

## 5. Syntax explained

Rows where the condition is false **or unknown (NULL)** are removed.

## 6. Sample tables

Load them first: see [DATABASE_SETUP_GUIDE](../../DATABASE_SETUP_GUIDE.md).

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

### Program 05: Single condition

```sql
SELECT student_name, age FROM students WHERE age >= 21 ORDER BY age, student_name;
```

**Expected output:**

| student_name | age |
|---|---|
| Aarav | 21 |
| Deepika | 21 |
| Charan | 22 |
| Eshan | 23 |

**Explanation:** Students aged 21 or more.

### Program 06: Multiple conditions

```sql
SELECT student_name, city, age FROM students WHERE city IN ('Bengaluru','Anantapur') AND (age < 21 OR admission_date < '2024-01-01') ORDER BY student_id;
```

**Expected output:**

| student_name | city | age |
|---|---|---|
| Aarav | Bengaluru | 21 |
| Bhavya | Anantapur | 20 |
| Fathima | Bengaluru | 20 |
| Gokul | Anantapur | 19 |

**Explanation:** Parentheses group the OR.

### Program 07: Pattern matching

```sql
SELECT student_name FROM students WHERE student_name LIKE '%a%a%' ORDER BY student_name;
```

**Expected output:**

| student_name |
|---|
| Aarav |
| Bhavya |
| Charan |
| Fathima |

**Explanation:** Names containing at least two letters a.

### Program 08: Regular expression (MySQL)

```sql
SELECT student_name FROM students WHERE student_name REGEXP '^(A|B|C)' ORDER BY student_name;
```

**Expected output:**

| student_name |
|---|
| Aarav |
| Bhavya |
| Charan |

**Explanation:** `REGEXP` is MySQL syntax; PostgreSQL uses `~`.

### Program 09: Handling NULL

```sql
SELECT student_name, COALESCE(city, 'Unknown') AS city FROM students WHERE city IS NULL OR city = 'Chennai' ORDER BY student_id;
```

**Expected output:**

| student_name | city |
|---|---|
| Deepika | Chennai |
| Eshan | Unknown |

**Explanation:** Show a placeholder for missing values.

## 8. Common mistakes

- Forgetting that `city <> 'X'` skips NULL cities.

## 9. Interview questions

**Q. What are the three logical values in SQL?**  
TRUE, FALSE and UNKNOWN.

## 10. Practice problems

1. Students admitted in 2023.

2. Employees with salary above 70000 in Bengaluru or Hyderabad.

3. Students with a known city not equal to Bengaluru.


Solutions: [practice_queries/02_where_conditions.sql](../practice_queries/02_where_conditions.sql)
