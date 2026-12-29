# Joining Three or More Tables, with Conditions and Aggregates

**Level:** Intermediate  |  **Folder:** `08_SQL_Joins`  |  [Examples](../examples/07_multi_table_joins.sql) · [Practice](../practice_queries/07_multi_table_joins.sql)

## 1. Introduction and definition

Joins can be chained; each adds one table.

## 2. Why do we use it?

Normalised data is spread out.

## 3. Real-world use

Invoices.

## 4. Syntax

```sql
SELECT cols FROM a JOIN b ON ... JOIN c ON ... WHERE ... GROUP BY ...;
```

## 5. Syntax explained

Each join works on the result of the previous one.

## Key comparisons and diagrams

```text
customers --< orders --< order_items >-- products
```
| JOIN | UNION |
|---|---|
| adds columns side by side | adds rows underneath |

## 6. Sample tables

Load them first: see [DATABASE_SETUP_GUIDE](../../DATABASE_SETUP_GUIDE.md).

**`customers`**

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |
| 4 | Deepak Jain | deepak@example.com | Delhi | 2025-01-20 |
| 5 | Esha Retail | esha@example.com | Bengaluru | 2025-02-11 |
| 6 | Ganesh Rao | ganesh@example.com | Hyderabad | 2025-03-03 |
| 7 | Harini S | NULL | Chennai | 2025-03-28 |
| 8 | Imran Khan | imran@example.com | Pune | 2025-04-10 |

**`orders`**

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |
| 1004 | 1 | 2025-02-18 | Delivered |
| 1005 | 4 | 2025-03-07 | Cancelled |
| 1006 | 5 | 2025-03-15 | Delivered |
| 1007 | 2 | 2025-04-02 | Delivered |
| 1008 | 6 | 2025-04-22 | Delivered |
| 1009 | 1 | 2025-05-09 | Delivered |
| 1010 | 7 | 2025-05-30 | Pending |
| 1011 | 5 | 2025-06-14 | Delivered |
| 1012 | 3 | 2025-06-27 | Pending |

**`order_items`**

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |
| 4 | 1003 | 106 | 50 | 80.00 |
| 5 | 1003 | 107 | 10 | 150.00 |
| 6 | 1004 | 103 | 5 | 1200.00 |
| 7 | 1005 | 105 | 1 | 12000.00 |
| 8 | 1006 | 101 | 2 | 54000.00 |
| 9 | 1007 | 102 | 10 | 550.00 |
| 10 | 1007 | 103 | 4 | 1150.00 |
| 11 | 1008 | 105 | 2 | 12000.00 |
| 12 | 1008 | 104 | 2 | 7500.00 |
| 13 | 1009 | 101 | 1 | 55000.00 |
| 14 | 1010 | 106 | 100 | 75.00 |
| 15 | 1011 | 104 | 1 | 7500.00 |

*17 rows in total; first 15 shown.*

**`products`**

| product_id | product_name | category | price | stock |
|---|---|---|---|---|
| 101 | Laptop | Electronics | 55000.00 | 15 |
| 102 | Mouse | Electronics | 600.00 | 200 |
| 103 | Keyboard | Electronics | 1200.00 | 120 |
| 104 | Office Chair | Furniture | 7500.00 | 30 |
| 105 | Desk | Furniture | 12000.00 | 10 |
| 106 | Notebook | Stationery | 80.00 | 500 |
| 107 | Pen Pack | Stationery | 150.00 | 0 |
| 108 | Monitor | Electronics | 14000.00 | 25 |

## 7. Examples, output and explanation

### Program 19: Four-table invoice

```sql
SELECT c.customer_name, o.order_id, p.product_name, i.quantity, i.quantity*i.unit_price AS amount
FROM customers c JOIN orders o ON o.customer_id=c.customer_id JOIN order_items i ON i.order_id=o.order_id JOIN products p ON p.product_id=i.product_id
WHERE c.customer_id=1 ORDER BY o.order_id, p.product_name;
```

**Expected output:**

| customer_name | order_id | product_name | quantity | amount |
|---|---|---|---|---|
| Asha Traders | 1001 | Laptop | 1 | 55000.00 |
| Asha Traders | 1001 | Mouse | 2 | 1200.00 |
| Asha Traders | 1004 | Keyboard | 5 | 6000.00 |
| Asha Traders | 1009 | Laptop | 1 | 55000.00 |

**Explanation:** Every line bought by one customer.

### Program 20: Join with GROUP BY

```sql
SELECT d.department_name, COUNT(e.employee_id) AS staff, COALESCE(SUM(e.salary),0) AS payroll FROM departments d LEFT JOIN employees e ON e.department_id=d.department_id GROUP BY d.department_id, d.department_name ORDER BY payroll DESC;
```

**Expected output:**

| department_name | staff | payroll |
|---|---|---|
| Engineering | 4 | 368000.00 |
| Data Analytics | 3 | 207000.00 |
| Sales | 3 | 200000.00 |
| Human Resources | 1 | 60000.00 |
| Legal | 0 | 0.00 |

**Explanation:** `COUNT(column)` gives 0 for empty departments.

### Program 21: Join with a non-equality condition

```sql
SELECT p1.product_name, p2.product_name AS cheaper_in_same_category FROM products p1 JOIN products p2 ON p2.category=p1.category AND p2.price<p1.price WHERE p1.category='Furniture' OR p1.category='Stationery' ORDER BY p1.product_id, p2.product_id;
```

**Expected output:**

| product_name | cheaper_in_same_category |
|---|---|
| Desk | Office Chair |
| Pen Pack | Notebook |

**Explanation:** Conditions are not limited to `=`.

## 8. Common mistakes

- Using `COUNT(*)` after a LEFT JOIN, which counts the NULL row as 1.

## 9. Interview questions

**Q. JOIN vs UNION?**  
JOIN combines columns by a condition; UNION appends rows.

## 10. Practice problems

1. Which customers bought a Laptop.

2. Course-wise average marks.

3. Distinct categories bought per customer.


Solutions: [practice_queries/07_multi_table_joins.sql](../practice_queries/07_multi_table_joins.sql)
