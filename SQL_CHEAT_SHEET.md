# SQL Cheat Sheet (MySQL 8.0)

Examples use the `sql_journey` sample database.

## Query shape
```sql
SELECT department_id, COUNT(*) AS n
FROM employees
WHERE salary > 50000
GROUP BY department_id
HAVING COUNT(*) > 1
ORDER BY n DESC, department_id
LIMIT 5;
```

## Filtering
```sql
SELECT * FROM employees WHERE salary BETWEEN 50000 AND 80000;
SELECT * FROM employees WHERE city IN ('Mumbai', 'Delhi');
SELECT * FROM employees WHERE employee_name LIKE 'A%';
SELECT * FROM employees WHERE department_id IS NULL;
```

## Joins
```sql
SELECT e.employee_name, d.department_name
FROM employees e
LEFT JOIN departments d ON d.department_id = e.department_id;
```

## Functions
```sql
SELECT CONCAT(employee_name, ' (', COALESCE(city, 'n/a'), ')') AS label,
       YEAR(hire_date) AS joined, ROUND(salary / 1000, 1) AS salary_k
FROM employees;
```

## CASE
```sql
SELECT product_name, CASE WHEN stock = 0 THEN 'Out' ELSE 'In stock' END AS status FROM products;
```

## Subquery and CTE
```sql
SELECT employee_name FROM employees WHERE salary > (SELECT AVG(salary) FROM employees);
WITH totals AS (SELECT order_id, SUM(quantity * unit_price) AS total FROM order_items GROUP BY order_id)
SELECT * FROM totals WHERE total > 10000;
```

## Window functions
```sql
SELECT employee_name, department_id, salary,
       DENSE_RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) AS dept_rank,
       SUM(salary) OVER (ORDER BY hire_date, employee_id) AS running_total
FROM employees;
```

## Change data
```sql
START TRANSACTION;
UPDATE products SET stock = stock - 1 WHERE product_id = 101 AND stock > 0;
ROLLBACK;
```

## Structure
```sql
CREATE TABLE cheat_demo (id INT AUTO_INCREMENT PRIMARY KEY, title VARCHAR(50) NOT NULL);
ALTER TABLE cheat_demo ADD created_on DATE;
CREATE INDEX idx_title ON cheat_demo (title);
DROP TABLE cheat_demo;
```

## Remember
- `NULL` is unknown: use `IS NULL`.
- `WHERE` filters rows, `HAVING` filters groups.
- `UNION` removes duplicates, `UNION ALL` keeps them.
- Always add `ORDER BY` when order matters.
