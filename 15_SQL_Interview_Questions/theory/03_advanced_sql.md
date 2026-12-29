# Advanced SQL interview questions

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
