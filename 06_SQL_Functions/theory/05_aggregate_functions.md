# Aggregate Functions: COUNT, SUM, AVG, MIN, MAX

**Level:** Beginner  |  **Folder:** `06_SQL_Functions`  |  [Examples](../examples/05_aggregate_functions.sql) · [Practice](../practice_queries/05_aggregate_functions.sql)

## 1. Introduction and definition

Aggregate functions turn many rows into one value.

## 2. Why do we use it?

Summaries for decisions.

## 3. Real-world use

Total sales, headcount, average rating.

## 4. Syntax

```sql
SELECT COUNT(*), SUM(col), AVG(col), MIN(col), MAX(col) FROM t;
```

## 5. Syntax explained

All except `COUNT(*)` ignore NULL. `SUM` of no rows is NULL, `COUNT` of no rows is 0.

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

### Program 23: COUNT variations

```sql
SELECT COUNT(*) AS employees_count, COUNT(city) AS with_city, COUNT(DISTINCT city) AS distinct_cities FROM employees;
```

**Expected output:**

| employees_count | with_city | distinct_cities |
|---|---|---|
| 12 | 11 | 6 |

**Explanation:** Three different counts.

### Program 24: SUM and AVG

```sql
SELECT SUM(salary) AS total_salary, ROUND(AVG(salary),2) AS average_salary FROM employees;
```

**Expected output:**

| total_salary | average_salary |
|---|---|
| 885000.00 | 73750.00 |

**Explanation:** Company payroll and mean.

### Program 25: MIN and MAX

```sql
SELECT MIN(salary) AS lowest, MAX(salary) AS highest, MIN(hire_date) AS first_hire, MAX(hire_date) AS last_hire FROM employees;
```

**Expected output:**

| lowest | highest | first_hire | last_hire |
|---|---|---|---|
| 50000.00 | 120000.00 | 2019-03-15 | 2024-07-01 |

**Explanation:** Works on numbers and dates.

### Program 26: Empty input

```sql
SELECT COUNT(*) AS c, SUM(salary) AS s FROM employees WHERE salary > 999999;
```

**Expected output:**

| c | s |
|---|---|
| 0 | NULL |

**Explanation:** Count is 0, sum is NULL.

## 8. Common mistakes

- Selecting a plain column next to an aggregate without GROUP BY.

## 9. Interview questions

**Q. COUNT(*) vs COUNT(col)?**  
COUNT(*) counts rows; COUNT(col) counts non-NULL values.

## 10. Practice problems

1. Total stock units.

2. Average marks in course 1.

3. Cheapest and costliest product price.


Solutions: [practice_queries/05_aggregate_functions.sql](../practice_queries/05_aggregate_functions.sql)
