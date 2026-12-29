# Basic SQL interview questions

### 1. What is SQL?

**Answer:** The language for managing relational data.

**Explanation:** It defines, changes, reads and secures data.

### 2. What is a database?

**Answer:** An organised collection of data.

**Explanation:** A DBMS manages it.

### 3. What is a table?

**Answer:** Data arranged in rows and columns.

**Explanation:** Each table describes one kind of thing.

### 4. What is a primary key?

**Answer:** A column set that uniquely identifies a row.

**Explanation:** It cannot be NULL, and a table has only one.

### 5. What is a foreign key?

**Answer:** A column referring to a key in another or the same table.

**Explanation:** It enforces referential integrity.

```sql
SELECT employee_name, department_id FROM employees ORDER BY employee_id LIMIT 3;
```

| employee_name | department_id |
|---|---|
| Anita Rao | 1 |
| Rahul Sharma | 1 |
| Kamal Basha | 2 |

### 6. What are DDL, DML, DQL, DCL and TCL?

**Answer:** Command groups for structure, data change, reading, permissions and transactions.

**Explanation:** CREATE, INSERT, SELECT, GRANT and COMMIT are examples.

### 7. What is the difference between CHAR and VARCHAR?

**Answer:** Fixed versus variable length.

**Explanation:** CHAR suits codes of constant size.

### 8. What is NULL?

**Answer:** A marker for a missing or unknown value.

**Explanation:** It is not zero or an empty string; test it with IS NULL.

```sql
SELECT employee_name FROM employees WHERE city IS NULL;
```

| employee_name |
|---|
| Meera Das |

### 9. What does DISTINCT do?

**Answer:** Removes duplicate result rows.

**Explanation:** It considers all selected columns together.

```sql
SELECT DISTINCT category FROM products ORDER BY category;
```

| category |
|---|
| Electronics |
| Furniture |
| Stationery |

### 10. What is the difference between WHERE and HAVING?

**Answer:** WHERE filters rows, HAVING filters groups.

**Explanation:** Aggregates are allowed only in HAVING.

### 11. What does ORDER BY do?

**Answer:** Sorts the result.

**Explanation:** Without it row order is not guaranteed.

### 12. What is an alias?

**Answer:** A temporary name for a column or table.

**Explanation:** It improves readability.

```sql
SELECT employee_name AS name FROM employees ORDER BY name LIMIT 3;
```

| name |
|---|
| Anita Rao |
| Arjun Reddy |
| Divya Menon |

### 13. What does LIMIT do?

**Answer:** Restricts the number of rows returned.

**Explanation:** SQL Server uses TOP or FETCH instead.

```sql
SELECT product_name FROM products ORDER BY price DESC LIMIT 3;
```

| product_name |
|---|
| Laptop |
| Monitor |
| Desk |

### 14. What is the difference between DELETE and TRUNCATE?

**Answer:** DELETE removes selected rows; TRUNCATE removes all.

**Explanation:** In MySQL TRUNCATE commits implicitly and resets AUTO_INCREMENT.

### 15. What are constraints?

**Answer:** Rules enforced on table data.

**Explanation:** NOT NULL, UNIQUE, PRIMARY KEY, FOREIGN KEY, CHECK and DEFAULT.

### 16. What is an aggregate function?

**Answer:** One that returns a single value from many rows.

**Explanation:** COUNT, SUM, AVG, MIN and MAX.

```sql
SELECT COUNT(*) AS n FROM employees;
```

| n |
|---|
| 12 |
