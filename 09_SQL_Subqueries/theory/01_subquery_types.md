# Single-row, Multiple-row, Single-column and Multiple-column Subqueries

**Level:** Intermediate  |  **Folder:** `09_SQL_Subqueries`  |  [Examples](../examples/01_subquery_types.sql) · [Practice](../practice_queries/01_subquery_types.sql)

## 1. Introduction and definition

A **subquery** is a SELECT inside another statement. It can return one value, one column of many rows, or several columns.

## 2. Why do we use it?

To use the result of one question inside another.

## 3. Real-world use

"Who earns above average?"

## 4. Syntax

```sql
WHERE col = (SELECT single_value ...)
WHERE col IN (SELECT one_column ...)
WHERE (c1, c2) IN (SELECT c1, c2 ...)
```

## 5. Syntax explained

A **non-correlated** subquery does not refer to the outer query and can run on its own.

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

### Program 01: Single-row

```sql
SELECT employee_name, salary FROM employees WHERE salary = (SELECT MAX(salary) FROM employees);
```

**Expected output:**

| employee_name | salary |
|---|---|
| Anita Rao | 120000.00 |

**Explanation:** The inner query returns one number.

### Program 02: Multiple-row, single column with IN

```sql
SELECT employee_name FROM employees WHERE department_id IN (SELECT department_id FROM departments WHERE location IN ('Mumbai','Chennai')) ORDER BY employee_id;
```

**Expected output:**

| employee_name |
|---|
| Vikram Singh |
| Sneha Iyer |
| Meera Das |
| Farhan Ali |

**Explanation:** The inner query returns a list.

### Program 03: Multiple columns

```sql
SELECT employee_name, department_id, salary FROM employees WHERE (department_id, salary) IN (SELECT department_id, MAX(salary) FROM employees GROUP BY department_id) ORDER BY department_id;
```

**Expected output:**

| employee_name | department_id | salary |
|---|---|---|
| Anita Rao | 1 | 120000.00 |
| Divya Menon | 2 | 72000.00 |
| Vikram Singh | 3 | 90000.00 |
| Meera Das | 4 | 60000.00 |

**Explanation:** Top earner per department.

### Program 04: ANY and ALL

```sql
SELECT product_name, price FROM products WHERE price > ALL (SELECT price FROM products WHERE category='Furniture') ORDER BY price;
SELECT product_name, price FROM products WHERE category='Stationery' AND price < ANY (SELECT price FROM products WHERE category='Electronics') ORDER BY price;
```

**Expected output:**

| product_name | price |
|---|---|
| Monitor | 14000.00 |
| Laptop | 55000.00 |

| product_name | price |
|---|---|
| Notebook | 80.00 |
| Pen Pack | 150.00 |

**Explanation:** Above every furniture price; below some electronics price.

### Program 05: Too many rows

```sql
SELECT employee_name FROM employees WHERE salary = (SELECT salary FROM employees WHERE department_id=1);
```

**Actual error:**

```text
ERROR 1242: Subquery returns more than 1 row
```

**Explanation:** `=` needs exactly one row.

## 8. Common mistakes

- Using `=` where the subquery can return several rows.

## 9. Interview questions

**Q. Correlated vs non-correlated?**  
A correlated subquery refers to the outer row and is logically evaluated per row.

## 10. Practice problems

1. Products above average price.

2. Students enrolled in Statistics.

3. Latest order.


Solutions: [practice_queries/01_subquery_types.sql](../practice_queries/01_subquery_types.sql)
