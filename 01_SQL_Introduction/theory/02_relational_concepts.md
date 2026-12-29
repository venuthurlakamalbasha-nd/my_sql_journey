# Tables, Rows, Columns, Keys and Relationships

**Level:** Beginner  |  **Folder:** `01_SQL_Introduction`  |  [Examples](../examples/02_relational_concepts.sql) · [Practice](../practice_queries/02_relational_concepts.sql)

## 1. Introduction and definition

A **table** holds data about one kind of thing. A **column** is one property, a **row** is one record. A **primary key** identifies each row; a **foreign key** points to a row in another table. The **schema** is the structure; the **data** is what is stored in it.

## 2. Why do we use it?

Splitting data into related tables avoids repeating the same facts and keeps data consistent.

## 3. Real-world use

An HR system stores each department once and lets every employee point to it by `department_id`.

## 4. Syntax

```sql
DESCRIBE table_name;
SHOW CREATE TABLE table_name;
```

## 5. Syntax explained

Both are MySQL commands that show a table's structure.

## 6. Sample tables

Load them first: see [DATABASE_SETUP_GUIDE](../../DATABASE_SETUP_GUIDE.md).

**`departments`**

| department_id | department_name | location |
|---|---|---|
| 1 | Engineering | Bengaluru |
| 2 | Data Analytics | Hyderabad |
| 3 | Sales | Mumbai |
| 4 | Human Resources | Chennai |
| 5 | Legal | Delhi |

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

### Program 04: See the structure of a table

```sql
DESCRIBE employees;
```

**Expected output:**

| Field | Type | Null | Key | Default | Extra |
|---|---|---|---|---|---|
| employee_id | int | NO | PRI | NULL |  |
| employee_name | varchar(50) | NO |  | NULL |  |
| email | varchar(80) | NO | UNI | NULL |  |
| department_id | int | YES | MUL | NULL |  |
| manager_id | int | YES | MUL | NULL |  |
| salary | decimal(10,2) | NO |  | NULL |  |
| hire_date | date | NO |  | NULL |  |
| city | varchar(50) | YES |  | NULL |  |

**Explanation:** `Key` shows PRI (primary), UNI (unique) and MUL (indexed, may repeat).

### Program 05: Follow a relationship

```sql
SELECT e.employee_name, d.department_name
FROM employees AS e
JOIN departments AS d ON d.department_id = e.department_id
WHERE e.employee_id <= 4
ORDER BY e.employee_id;
```

**Expected output:**

| employee_name | department_name |
|---|---|
| Anita Rao | Engineering |
| Rahul Sharma | Engineering |
| Kamal Basha | Data Analytics |
| Priya Nair | Data Analytics |

**Explanation:** The foreign key `department_id` is matched with the primary key of `departments`.

### Program 06: Count rows per table

```sql
SELECT 'departments' AS table_name, COUNT(*) AS row_count FROM departments
UNION ALL
SELECT 'employees', COUNT(*) FROM employees
ORDER BY table_name;
```

**Expected output:**

| table_name | row_count |
|---|---|
| departments | 5 |
| employees | 12 |

**Explanation:** Two counts stacked into one result with `UNION ALL`.

## 8. Common mistakes

- Storing the department name in every employee row.
- Assuming rows have a natural order. Without `ORDER BY`, order is not guaranteed.

## 9. Interview questions

**Q. What is a tuple and an attribute?**  
Relational-theory names for a row and a column.

**Q. What is a schema?**  
The definition of tables, columns and constraints. In MySQL, schema and database mean the same.

## 10. Practice problems

1. Describe the departments table.

2. Show each employee with the id of their manager.

3. How many employees have a department?


Solutions: [practice_queries/02_relational_concepts.sql](../practice_queries/02_relational_concepts.sql)
