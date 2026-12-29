# Subqueries interview questions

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
