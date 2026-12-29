# Scenario Based interview questions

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
