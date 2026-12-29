# SQL Interview Questions and Answers

## Basic SQL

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

## Intermediate SQL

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

## Advanced SQL

### 33. What is a CTE?

**Answer:** A named result defined with WITH for one statement.

**Explanation:** It can be recursive.

```sql
WITH t AS (SELECT MAX(salary) AS m FROM employees) SELECT m FROM t;
```

| m |
|---|
| 120000.00 |

### 34. What is a recursive CTE?

**Answer:** A CTE that references itself.

**Explanation:** It has an anchor part and a recursive part.

### 35. What is a window function?

**Answer:** A calculation over related rows that keeps each row.

**Explanation:** Defined with OVER().

```sql
SELECT employee_name, SUM(salary) OVER() AS total FROM employees ORDER BY employee_id LIMIT 2;
```

| employee_name | total |
|---|---|
| Anita Rao | 885000.00 |
| Rahul Sharma | 885000.00 |

### 36. What is a stored procedure?

**Answer:** Saved SQL run with CALL.

**Explanation:** It can take IN and OUT parameters.

### 37. What is a stored function?

**Answer:** Saved logic returning one value.

**Explanation:** It can be used in expressions.

### 38. What is a trigger?

**Answer:** Code run automatically on data changes.

**Explanation:** MySQL triggers fire per row.

### 39. What is a transaction?

**Answer:** A group of statements treated as one unit.

**Explanation:** Ends with COMMIT or ROLLBACK.

### 40. What are ACID properties?

**Answer:** Atomicity, Consistency, Isolation, Durability.

**Explanation:** They make transactions reliable.

### 41. What are the isolation levels?

**Answer:** Read uncommitted, read committed, repeatable read, serializable.

**Explanation:** Higher levels prevent more anomalies with less concurrency.

### 42. What is a phantom read?

**Answer:** New rows appearing when a range is read again in one transaction.

**Explanation:** Serializable prevents it.

### 43. What is a deadlock?

**Answer:** Transactions waiting on each other's locks.

**Explanation:** The database aborts one; the application should retry.

### 44. What is MVCC?

**Answer:** Multi-version concurrency control.

**Explanation:** Readers see a snapshot, so they normally do not block writers.

### 45. What is SQL injection?

**Answer:** Input changing the meaning of a query.

**Explanation:** Prevent it with bound parameters.

### 46. What is the difference between a shared and an exclusive lock?

**Answer:** Shared allows other readers to lock; exclusive blocks other locks.

**Explanation:** FOR SHARE and FOR UPDATE request them.

## Database Design

### 47. What is normalisation?

**Answer:** Organising tables to reduce redundancy.

**Explanation:** It prevents update, insert and delete anomalies.

### 48. What is 1NF?

**Answer:** Atomic values and no repeating groups.

**Explanation:** One fact per cell.

### 49. What is 2NF?

**Answer:** No partial dependency on a composite key.

**Explanation:** Applies on top of 1NF.

### 50. What is 3NF?

**Answer:** No transitive dependency of non-key columns.

**Explanation:** Applies on top of 2NF.

### 51. What is BCNF?

**Answer:** Every determinant is a superkey.

**Explanation:** Stricter than 3NF.

### 52. What is denormalisation?

**Answer:** Adding redundancy to speed reads.

**Explanation:** It needs a way to keep copies consistent.

### 53. What is an ER diagram?

**Answer:** A picture of entities and relationships.

**Explanation:** Used before creating tables.

### 54. What is cardinality?

**Answer:** How many rows relate to how many.

**Explanation:** 1:1, 1:N and M:N.

### 55. How is many-to-many implemented?

**Answer:** With a junction table.

**Explanation:** It holds two foreign keys.

```sql
SELECT COUNT(*) AS links FROM enrollments;
```

| links |
|---|
| 12 |

### 56. What is a candidate key?

**Answer:** Any minimal unique identifier.

**Explanation:** One is chosen as primary.

### 57. What is an alternate key?

**Answer:** A candidate key not chosen as primary.

**Explanation:** Declare it UNIQUE.

### 58. What is a surrogate key?

**Answer:** A system-generated identifier.

**Explanation:** It has no business meaning.

### 59. What is referential integrity?

**Answer:** Foreign keys must point to existing rows or be NULL.

**Explanation:** Enforced by constraints.

### 60. What is the difference between a schema and an instance?

**Answer:** Structure versus the data at a moment.

**Explanation:** In MySQL "schema" also means database.

### 61. OLTP versus OLAP?

**Answer:** Transaction processing versus analysis.

**Explanation:** OLTP is normalised; OLAP often uses star schemas.

### 62. What is a star schema?

**Answer:** A fact table surrounded by dimension tables.

**Explanation:** Common in data warehouses.

## Joins

### 63. What is a join?

**Answer:** Combining rows of tables using a condition.

**Explanation:** Usually key equality.

### 64. What is an INNER JOIN?

**Answer:** Only matching rows.

**Explanation:** NULL keys never match.

```sql
SELECT COUNT(*) AS n FROM employees e JOIN departments d USING(department_id);
```

| n |
|---|
| 11 |

### 65. What is a LEFT JOIN?

**Answer:** All left rows plus matches.

**Explanation:** Unmatched columns are NULL.

```sql
SELECT COUNT(*) AS n FROM employees e LEFT JOIN departments d USING(department_id);
```

| n |
|---|
| 12 |

### 66. What is a RIGHT JOIN?

**Answer:** All right rows plus matches.

**Explanation:** It mirrors LEFT JOIN.

### 67. Does MySQL support FULL OUTER JOIN?

**Answer:** No.

**Explanation:** Combine LEFT and RIGHT joins with UNION ALL and a NULL filter.

### 68. What is a CROSS JOIN?

**Answer:** Every combination of rows.

**Explanation:** Size is the product of row counts.

```sql
SELECT COUNT(*) AS n FROM departments CROSS JOIN courses;
```

| n |
|---|
| 20 |

### 69. What is the difference between ON and WHERE in an outer join?

**Answer:** ON decides matching; WHERE filters the result.

**Explanation:** A right-table filter in WHERE removes unmatched rows.

### 70. How do you find rows without a match?

**Answer:** Anti-join with LEFT JOIN and IS NULL, or NOT EXISTS.

**Explanation:** Both express the same question.

```sql
SELECT c.customer_name FROM customers c LEFT JOIN orders o USING(customer_id) WHERE o.order_id IS NULL;
```

| customer_name |
|---|
| Imran Khan |

### 71. Why can a join increase SUM results?

**Answer:** One row matching many rows is repeated.

**Explanation:** Aggregate before joining.

### 72. JOIN versus UNION?

**Answer:** Columns side by side versus rows stacked.

**Explanation:** UNION needs equal column counts.

### 73. What is USING?

**Answer:** Shorthand for equal-named join columns.

**Explanation:** The column appears once in SELECT *.

### 74. What is a NATURAL JOIN?

**Answer:** A join on all same-named columns.

**Explanation:** Avoid it, because schema changes alter its meaning.

### 75. What join algorithms does MySQL use?

**Answer:** Nested-loop variants and hash join.

**Explanation:** Hash join is available from 8.0.18.

## Subqueries

### 76. What is a subquery?

**Answer:** A query inside another statement.

**Explanation:** It can appear in SELECT, FROM or WHERE.

### 77. What is a correlated subquery?

**Answer:** One that references the outer row.

**Explanation:** Logically evaluated per row.

```sql
SELECT employee_name FROM employees e WHERE salary>(SELECT AVG(salary) FROM employees x WHERE x.department_id=e.department_id) ORDER BY employee_id;
```

| employee_name |
|---|
| Anita Rao |
| Kamal Basha |
| Vikram Singh |
| Divya Menon |

### 78. What is a scalar subquery?

**Answer:** Returns one value.

**Explanation:** More than one row is an error.

### 79. What is a derived table?

**Answer:** A subquery in FROM.

**Explanation:** It needs an alias.

### 80. What does ANY mean?

**Answer:** True if the comparison holds for at least one value.

**Explanation:** = ANY is the same as IN.

### 81. What does ALL mean?

**Answer:** True if it holds for every value.

**Explanation:** It is true for an empty set.

### 82. Why might NOT IN return nothing?

**Answer:** The list contains NULL.

**Explanation:** Comparisons become unknown.

### 83. How do you get the second highest salary?

**Answer:** MAX of salaries below the MAX.

**Explanation:** DENSE_RANK is more general.

```sql
SELECT MAX(salary) AS s FROM employees WHERE salary<(SELECT MAX(salary) FROM employees);
```

| s |
|---|
| 90000.00 |

### 84. Subquery or join?

**Answer:** Choose the clearer one and check the plan.

**Explanation:** Optimizers often convert between them.

### 85. What is error 1093 in MySQL?

**Answer:** Reading the table being modified in a subquery.

**Explanation:** Wrap it in a derived table.

## Window Functions

### 86. What does OVER() do?

**Answer:** Defines the window of rows.

**Explanation:** Empty parentheses mean all rows.

### 87. What is PARTITION BY?

**Answer:** Splits rows into groups for the window.

**Explanation:** Rows are not collapsed.

### 88. ROW_NUMBER versus RANK versus DENSE_RANK?

**Answer:** Unique numbers; ties with gaps; ties without gaps.

**Explanation:** Choose by how ties should count.

```sql
SELECT salary, ROW_NUMBER() OVER(ORDER BY salary DESC) AS a, RANK() OVER(ORDER BY salary DESC) AS b, DENSE_RANK() OVER(ORDER BY salary DESC) AS c FROM employees ORDER BY salary DESC, a LIMIT 5;
```

| salary | a | b | c |
|---|---|---|---|
| 120000.00 | 1 | 1 | 1 |
| 90000.00 | 2 | 2 | 2 |
| 85000.00 | 3 | 3 | 3 |
| 85000.00 | 4 | 3 | 3 |
| 78000.00 | 5 | 5 | 4 |

### 89. What does NTILE do?

**Answer:** Splits ordered rows into buckets.

**Explanation:** Sizes differ by at most one.

### 90. What do LAG and LEAD do?

**Answer:** Read the previous or next row.

**Explanation:** Useful for growth calculations.

### 91. Why does LAST_VALUE surprise people?

**Answer:** The default frame ends at the current row's peers.

**Explanation:** Specify a full frame.

### 92. How do you compute a running total?

**Answer:** SUM with ORDER BY in OVER.

**Explanation:** Use a ROWS frame for row-by-row totals.

```sql
SELECT order_id, COUNT(*) OVER(ORDER BY order_date, order_id) AS running FROM orders ORDER BY order_date, order_id LIMIT 3;
```

| order_id | running |
|---|---|
| 1001 | 1 |
| 1002 | 2 |
| 1003 | 3 |

### 93. How do you compute a moving average?

**Answer:** AVG with a ROWS frame.

**Explanation:** For example 2 PRECEDING to CURRENT ROW.

### 94. ROWS versus RANGE?

**Answer:** Physical rows versus value-based peers.

**Explanation:** Ties behave differently.

### 95. How do you get top N per group?

**Answer:** Rank inside a CTE, then filter.

**Explanation:** Window functions cannot be used in WHERE.

## Scenario Based

### 96. Find customers who never ordered.

**Answer:** Use an anti-join.

**Explanation:** NOT EXISTS reads naturally.

```sql
SELECT customer_name FROM customers c WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.customer_id=c.customer_id);
```

| customer_name |
|---|
| Imran Khan |

### 97. A report total is double the real figure. Why?

**Answer:** Join fan-out.

**Explanation:** Check the grain of each joined table.

### 98. How would you find the latest order per customer?

**Answer:** ROW_NUMBER by customer ordered by date.

**Explanation:** Filter to 1.

```sql
WITH r AS (SELECT customer_id, order_date, ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_date DESC) AS rn FROM orders) SELECT customer_id, order_date FROM r WHERE rn=1 ORDER BY customer_id;
```

| customer_id | order_date |
|---|---|
| 1 | 2025-05-09 |
| 2 | 2025-04-02 |
| 3 | 2025-06-27 |
| 4 | 2025-03-07 |
| 5 | 2025-06-14 |
| 6 | 2025-04-22 |
| 7 | 2025-05-30 |

### 99. How do you show months with no sales?

**Answer:** Generate months and LEFT JOIN.

**Explanation:** A recursive CTE can build the calendar.

### 100. Two users buy the last item together. How do you prevent overselling?

**Answer:** Lock the row or update conditionally.

**Explanation:** UPDATE ... SET stock=stock-1 WHERE id=? AND stock>0, then check affected rows.

### 101. You ran UPDATE without WHERE. What now?

**Answer:** Roll back if in a transaction; otherwise restore from backup and binary logs.

**Explanation:** Prevent it with safe update mode and reviews.

### 102. How would you add a column to a huge table safely?

**Answer:** Check online DDL support, test, and back up.

**Explanation:** Some changes are instant in MySQL 8.0, others rebuild the table.

### 103. How do you find employees earning more than their manager?

**Answer:** Self join on manager_id.

**Explanation:** Compare the two salaries.

```sql
SELECT e.employee_name FROM employees e JOIN employees m ON m.employee_id=e.manager_id WHERE e.salary>m.salary;
```

| employee_name |
|---|
| Divya Menon |

### 104. How would you pivot statuses into columns?

**Answer:** Conditional aggregation.

**Explanation:** One CASE per column.

### 105. How do you verify data after a migration?

**Answer:** Compare counts, totals and EXCEPT results in both directions.

**Explanation:** Also spot-check rows.

## Query Optimization

### 106. How do you investigate a slow query?

**Answer:** Measure, run EXPLAIN, check indexes, rewrite, measure again.

**Explanation:** The slow query log helps find candidates.

### 107. What does EXPLAIN show?

**Answer:** The planned access paths.

**Explanation:** EXPLAIN ANALYZE adds actual timings.

### 108. What is a full table scan?

**Answer:** Reading every row.

**Explanation:** Fine for tiny tables or unselective filters.

### 109. What is a covering index?

**Answer:** An index containing every column the query needs.

**Explanation:** Extra shows Using index.

### 110. What is the leftmost prefix rule?

**Answer:** A composite index is used from its first column.

**Explanation:** Order columns by how you filter.

### 111. What is a sargable condition?

**Answer:** One that can use an index.

**Explanation:** Avoid functions on indexed columns.

### 112. Why avoid SELECT *?

**Answer:** Extra data transfer and fragile code.

**Explanation:** It can also prevent covering indexes.

### 113. Do indexes speed up everything?

**Answer:** No.

**Explanation:** They slow writes and use space.

### 114. Why is a large OFFSET slow?

**Answer:** Skipped rows are still read.

**Explanation:** Use keyset pagination.

### 115. EXISTS or COUNT(*) > 0?

**Answer:** EXISTS.

**Explanation:** It can stop at the first match.

### 116. What is selectivity?

**Answer:** The fraction of rows a condition keeps.

**Explanation:** Indexes help most with few matching rows.
