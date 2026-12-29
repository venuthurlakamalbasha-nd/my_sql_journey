# Joins interview questions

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
