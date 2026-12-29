# Aggregation with Joins: Business Reports

**Level:** Intermediate  |  **Folder:** `07_SQL_Aggregation`  |  [Examples](../examples/04_business_reports.sql) · [Practice](../practice_queries/04_business_reports.sql)

## 1. Introduction and definition

Join first to bring data together, then group to summarise it.

## 2. Why do we use it?

Real facts are spread over several tables.

## 3. Real-world use

Sales dashboards.

## 4. Syntax

```sql
SELECT key, SUM(qty*price) FROM a JOIN b ON ... WHERE ... GROUP BY key;
```

## 5. Syntax explained

Revenue here counts only `Delivered` orders.

## 6. Sample tables

Load them first: see [DATABASE_SETUP_GUIDE](../../DATABASE_SETUP_GUIDE.md).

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

## 7. Examples, output and explanation

### Program 13: Total sales by month

```sql
SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month, SUM(i.quantity*i.unit_price) AS revenue
FROM orders o JOIN order_items i ON i.order_id=o.order_id
WHERE o.status='Delivered' GROUP BY sales_month ORDER BY sales_month;
```

**Expected output:**

| sales_month | revenue |
|---|---|
| 2025-01 | 86200.00 |
| 2025-02 | 11500.00 |
| 2025-03 | 108000.00 |
| 2025-04 | 49100.00 |
| 2025-05 | 55000.00 |
| 2025-06 | 9300.00 |

**Explanation:** One row per month.

### Program 14: Customer-wise purchase totals

```sql
SELECT c.customer_name, SUM(i.quantity*i.unit_price) AS total_purchase
FROM customers c JOIN orders o ON o.customer_id=c.customer_id JOIN order_items i ON i.order_id=o.order_id
WHERE o.status='Delivered' GROUP BY c.customer_id, c.customer_name ORDER BY total_purchase DESC, c.customer_name;
```

**Expected output:**

| customer_name | total_purchase |
|---|---|
| Esha Retail | 117300.00 |
| Asha Traders | 117200.00 |
| Bharat Stores | 40100.00 |
| Ganesh Rao | 39000.00 |
| Chitra Mart | 5500.00 |

**Explanation:** Grouping by id keeps two customers with one name apart.

### Program 15: Product-wise revenue

```sql
SELECT p.product_name, SUM(i.quantity) AS units, SUM(i.quantity*i.unit_price) AS revenue
FROM products p JOIN order_items i ON i.product_id=p.product_id JOIN orders o ON o.order_id=i.order_id
WHERE o.status='Delivered' GROUP BY p.product_id, p.product_name ORDER BY revenue DESC;
```

**Expected output:**

| product_name | units | revenue |
|---|---|---|
| Laptop | 4 | 218000.00 |
| Office Chair | 7 | 52500.00 |
| Desk | 2 | 24000.00 |
| Keyboard | 9 | 10600.00 |
| Mouse | 15 | 8500.00 |
| Notebook | 50 | 4000.00 |
| Pen Pack | 10 | 1500.00 |

**Explanation:** Unsold products are absent; use LEFT JOIN to include them.

## 8. Common mistakes

- Joining two one-to-many tables before summing, which multiplies totals.

## 9. Interview questions

**Q. How do you avoid double counting after joins?**  
Aggregate each child table separately first, then join.

## 10. Practice problems

1. Revenue by category.

2. Orders per customer city.

3. Average order value of delivered orders.


Solutions: [practice_queries/04_business_reports.sql](../practice_queries/04_business_reports.sql)
