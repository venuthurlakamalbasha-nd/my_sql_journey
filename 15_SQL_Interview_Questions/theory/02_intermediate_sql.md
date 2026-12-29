# Intermediate SQL interview questions

### 17. In what order are SELECT clauses logically processed?

**Answer:** FROM, WHERE, GROUP BY, HAVING, SELECT, DISTINCT, ORDER BY, LIMIT.

**Explanation:** This explains why WHERE cannot use SELECT aliases.

### 18. What is the difference between UNION and UNION ALL?

**Answer:** UNION removes duplicates.

**Explanation:** UNION ALL is cheaper.

### 19. What is CASE?

**Answer:** Conditional logic inside SQL.

**Explanation:** The first true branch wins.

```sql
SELECT product_name, CASE WHEN price>5000 THEN 'premium' ELSE 'basic' END AS tier FROM products ORDER BY product_id LIMIT 4;
```

| product_name | tier |
|---|---|
| Laptop | premium |
| Mouse | basic |
| Keyboard | basic |
| Office Chair | premium |

### 20. How do aggregates treat NULL?

**Answer:** They ignore it, except COUNT(*).

**Explanation:** AVG divides by the count of non-NULL values.

### 21. What is COALESCE?

**Answer:** Returns the first non-NULL argument.

**Explanation:** It is standard SQL.

```sql
SELECT customer_name, COALESCE(email,'n/a') AS email FROM customers ORDER BY customer_id LIMIT 3;
```

| customer_name | email |
|---|---|
| Asha Traders | asha@example.com |
| Bharat Stores | bharat@example.com |
| Chitra Mart | n/a |

### 22. What does NULLIF do?

**Answer:** Returns NULL when both arguments are equal.

**Explanation:** Often used to avoid division by zero.

### 23. How do you find duplicate values?

**Answer:** GROUP BY the column and keep COUNT(*) > 1.

**Explanation:** Group by all columns that define a duplicate.

```sql
SELECT salary, COUNT(*) AS n FROM employees GROUP BY salary HAVING COUNT(*)>1 ORDER BY salary;
```

| salary | n |
|---|---|
| 55000.00 | 2 |
| 85000.00 | 2 |

### 24. How do you delete duplicates but keep one?

**Answer:** Delete rows for which an equal row with a smaller id exists.

**Explanation:** ROW_NUMBER in a CTE is another way.

### 25. What is a view?

**Answer:** A stored query used like a table.

**Explanation:** It holds no data unless materialised.

### 26. What is a temporary table?

**Answer:** A table visible only to your session.

**Explanation:** It is dropped when the session ends.

### 27. What is AUTO_INCREMENT?

**Answer:** MySQL's automatic number generator.

**Explanation:** Gaps can appear after rollbacks or deletes.

### 28. Can a table have several UNIQUE keys?

**Answer:** Yes.

**Explanation:** MySQL allows several NULLs in a unique column.

### 29. What is a composite key?

**Answer:** A key made of several columns.

**Explanation:** The combination must be unique.

### 30. What is BETWEEN?

**Answer:** An inclusive range test.

**Explanation:** For DATETIME prefer >= and < conditions.

### 31. What is the difference between IN and EXISTS?

**Answer:** IN compares a value with a list; EXISTS tests for rows.

**Explanation:** NOT EXISTS is safe with NULLs, NOT IN is not.

### 32. What is a self join?

**Answer:** A table joined to itself.

**Explanation:** Used for hierarchies.
