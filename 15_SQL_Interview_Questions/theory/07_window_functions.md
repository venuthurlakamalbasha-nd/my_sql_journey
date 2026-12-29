# Window Functions interview questions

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
