# E-Commerce Sales Analysis

## Introduction and business problem
A small online shop wants to know what sells, who buys, how revenue moves and whether payments match orders.

## How to run
1. Run [01_schema_and_data.sql](01_schema_and_data.sql) (creates the `proj_ecommerce` database).
2. Run [02_analysis_queries.sql](02_analysis_queries.sql).

## Design note
Revenue counts only `Completed` orders. `unit_price` is stored on the order line because product prices change.

## ER diagram
```mermaid
erDiagram
    customers ||--o{ orders : places
    orders ||--|{ order_details : contains
    products ||--o{ order_details : "appears in"
    orders ||--o{ payments : "paid by"
```

## Database schema
**customers**

| column | type | key | nullable |
|---|---|---|---|
| customer_id | int | PRI | NO |
| customer_name | varchar(50) |  | NO |
| city | varchar(30) |  | NO |

**order_details**

| column | type | key | nullable |
|---|---|---|---|
| order_id | int | PRI | NO |
| product_id | int | PRI | NO |
| quantity | int |  | NO |
| unit_price | int |  | NO |

**orders**

| column | type | key | nullable |
|---|---|---|---|
| order_id | int | PRI | NO |
| customer_id | int | MUL | NO |
| order_date | date | MUL | NO |
| status | varchar(12) |  | NO |

**payments**

| column | type | key | nullable |
|---|---|---|---|
| payment_id | int | PRI | NO |
| order_id | int | MUL | NO |
| paid_on | date |  | NO |
| method | varchar(10) |  | NO |
| amount | int |  | NO |

**products**

| column | type | key | nullable |
|---|---|---|---|
| product_id | int | PRI | NO |
| product_name | varchar(50) |  | NO |
| category | varchar(30) |  | NO |
| price | int |  | NO |

## CREATE TABLE statements
The INSERT statements are in [01_schema_and_data.sql](01_schema_and_data.sql).

```sql
CREATE TABLE customers (customer_id INT PRIMARY KEY, customer_name VARCHAR(50) NOT NULL, city VARCHAR(30) NOT NULL);

CREATE TABLE products (product_id INT PRIMARY KEY, product_name VARCHAR(50) NOT NULL, category VARCHAR(30) NOT NULL, price INT NOT NULL CHECK (price > 0));

CREATE TABLE orders (order_id INT PRIMARY KEY, customer_id INT NOT NULL, order_date DATE NOT NULL, status VARCHAR(12) NOT NULL CHECK (status IN ('Completed','Cancelled')),
  KEY idx_order_date (order_date), FOREIGN KEY (customer_id) REFERENCES customers(customer_id));

CREATE TABLE order_details (order_id INT, product_id INT, quantity INT NOT NULL CHECK (quantity > 0), unit_price INT NOT NULL,
  PRIMARY KEY (order_id, product_id), FOREIGN KEY (order_id) REFERENCES orders(order_id), FOREIGN KEY (product_id) REFERENCES products(product_id));

CREATE TABLE payments (payment_id INT PRIMARY KEY, order_id INT NOT NULL, paid_on DATE NOT NULL, method VARCHAR(10) NOT NULL, amount INT NOT NULL CHECK (amount > 0),
  FOREIGN KEY (order_id) REFERENCES orders(order_id));
```

## Sample data
**customers**

| customer_id | customer_name | city |
|---|---|---|
| 1 | Aditi | Bengaluru |
| 2 | Bilal | Mumbai |
| 3 | Carol | Chennai |
| 4 | Dev | Delhi |
| 5 | Elina | Pune |
| 6 | Feroz | Hyderabad |

**order_details**

| order_id | product_id | quantity | unit_price |
|---|---|---|---|
| 501 | 1 | 1 | 18000 |
| 501 | 2 | 1 | 2500 |
| 502 | 3 | 2 | 3000 |
| 503 | 5 | 1 | 4000 |
| 503 | 6 | 4 | 400 |
| 504 | 4 | 5 | 600 |
| 505 | 1 | 1 | 18000 |
| 506 | 1 | 1 | 17500 |
| 507 | 2 | 2 | 2400 |
| 507 | 4 | 2 | 600 |
| 508 | 3 | 1 | 3000 |
| 509 | 1 | 1 | 18000 |

*16 rows in total; first 12 shown.*

**orders**

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 501 | 1 | 2025-01-05 | Completed |
| 502 | 2 | 2025-01-18 | Completed |
| 503 | 3 | 2025-02-02 | Completed |
| 504 | 1 | 2025-02-20 | Completed |
| 505 | 4 | 2025-02-25 | Cancelled |
| 506 | 5 | 2025-03-03 | Completed |
| 507 | 2 | 2025-03-21 | Completed |
| 508 | 1 | 2025-04-10 | Completed |
| 509 | 3 | 2025-04-28 | Completed |
| 510 | 6 | 2025-05-07 | Completed |
| 511 | 5 | 2025-05-19 | Completed |
| 512 | 4 | 2025-06-01 | Completed |

**payments**

| payment_id | order_id | paid_on | method | amount |
|---|---|---|---|---|
| 1 | 501 | 2025-01-05 | UPI | 20500 |
| 2 | 502 | 2025-01-18 | Card | 6000 |
| 3 | 503 | 2025-02-02 | NetBanking | 5600 |
| 4 | 504 | 2025-02-20 | UPI | 3000 |
| 5 | 506 | 2025-03-03 | NetBanking | 17500 |
| 6 | 507 | 2025-03-21 | UPI | 6000 |
| 7 | 508 | 2025-04-10 | Card | 3000 |
| 8 | 509 | 2025-04-28 | NetBanking | 18000 |
| 9 | 510 | 2025-05-07 | UPI | 3800 |
| 10 | 511 | 2025-05-19 | Card | 7800 |

**products**

| product_id | product_name | category | price |
|---|---|---|---|
| 1 | Smartphone | Electronics | 18000 |
| 2 | Headphones | Electronics | 2500 |
| 3 | Running Shoes | Fashion | 3000 |
| 4 | T-Shirt | Fashion | 600 |
| 5 | Mixer Grinder | Home | 4000 |
| 6 | Water Bottle | Home | 400 |

## Queries, outputs and explanations
### 1. Total revenue

```sql
SELECT SUM(d.quantity*d.unit_price) AS total_revenue FROM orders o JOIN order_details d USING(order_id) WHERE o.status='Completed';
```

| total_revenue |
|---|
| 93800 |

Cancelled orders are excluded.

### 2. Top-selling products

```sql
SELECT p.product_name, SUM(d.quantity) AS units, SUM(d.quantity*d.unit_price) AS revenue FROM products p JOIN order_details d USING(product_id) JOIN orders o USING(order_id) WHERE o.status='Completed' GROUP BY p.product_id, p.product_name ORDER BY units DESC, revenue DESC LIMIT 3;
```

| product_name | units | revenue |
|---|---|---|
| Water Bottle | 16 | 6200 |
| T-Shirt | 10 | 6000 |
| Smartphone | 3 | 53500 |

Ranks by units, then revenue.

### 3. Monthly sales

```sql
SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month, COUNT(DISTINCT o.order_id) AS orders_count, SUM(d.quantity*d.unit_price) AS revenue FROM orders o JOIN order_details d USING(order_id) WHERE o.status='Completed' GROUP BY sales_month ORDER BY sales_month;
```

| sales_month | orders_count | revenue |
|---|---|---|
| 2025-01 | 2 | 26500 |
| 2025-02 | 2 | 8600 |
| 2025-03 | 2 | 23500 |
| 2025-04 | 2 | 21000 |
| 2025-05 | 2 | 11600 |
| 2025-06 | 1 | 2600 |

COUNT(DISTINCT) avoids counting order lines as orders.

### 4. Customer purchase history

```sql
SELECT c.customer_name, o.order_id, o.order_date, p.product_name, d.quantity, d.quantity*d.unit_price AS amount FROM customers c JOIN orders o USING(customer_id) JOIN order_details d USING(order_id) JOIN products p USING(product_id) WHERE c.customer_id=1 AND o.status='Completed' ORDER BY o.order_date, p.product_name;
```

| customer_name | order_id | order_date | product_name | quantity | amount |
|---|---|---|---|---|---|
| Aditi | 501 | 2025-01-05 | Headphones | 1 | 2500 |
| Aditi | 501 | 2025-01-05 | Smartphone | 1 | 18000 |
| Aditi | 504 | 2025-02-20 | T-Shirt | 5 | 3000 |
| Aditi | 508 | 2025-04-10 | Running Shoes | 1 | 3000 |

All purchases of customer 1.

### 5. Repeat customers

```sql
SELECT c.customer_name, COUNT(*) AS completed_orders FROM customers c JOIN orders o USING(customer_id) WHERE o.status='Completed' GROUP BY c.customer_id, c.customer_name HAVING COUNT(*)>1 ORDER BY completed_orders DESC, c.customer_name;
```

| customer_name | completed_orders |
|---|---|
| Aditi | 3 |
| Bilal | 2 |
| Carol | 2 |
| Elina | 2 |

HAVING keeps customers with two or more orders.

### 6. Highest-value customers

```sql
SELECT c.customer_name, SUM(d.quantity*d.unit_price) AS total_spend FROM customers c JOIN orders o USING(customer_id) JOIN order_details d USING(order_id) WHERE o.status='Completed' GROUP BY c.customer_id, c.customer_name ORDER BY total_spend DESC LIMIT 3;
```

| customer_name | total_spend |
|---|---|
| Aditi | 26500 |
| Elina | 25300 |
| Carol | 23600 |

Top three by completed spend.

### 7. Product category performance

```sql
SELECT p.category, SUM(d.quantity) AS units, SUM(d.quantity*d.unit_price) AS revenue, ROUND(100*SUM(d.quantity*d.unit_price)/SUM(SUM(d.quantity*d.unit_price)) OVER (),2) AS revenue_pct FROM products p JOIN order_details d USING(product_id) JOIN orders o USING(order_id) WHERE o.status='Completed' GROUP BY p.category ORDER BY revenue DESC;
```

| category | units | revenue | revenue_pct |
|---|---|---|---|
| Electronics | 6 | 60800 | 64.82 |
| Home | 19 | 18000 | 19.19 |
| Fashion | 13 | 15000 | 15.99 |

A window over grouped totals gives each share.

### 8. Monthly growth

```sql
WITH m AS (SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS sales_month, SUM(d.quantity*d.unit_price) AS revenue FROM orders o JOIN order_details d USING(order_id) WHERE o.status='Completed' GROUP BY sales_month) SELECT sales_month, revenue, ROUND(100*(revenue-LAG(revenue) OVER (ORDER BY sales_month))/LAG(revenue) OVER (ORDER BY sales_month),2) AS growth_pct FROM m ORDER BY sales_month;
```

| sales_month | revenue | growth_pct |
|---|---|---|
| 2025-01 | 26500 | NULL |
| 2025-02 | 8600 | -67.55 |
| 2025-03 | 23500 | 173.26 |
| 2025-04 | 21000 | -10.64 |
| 2025-05 | 11600 | -44.76 |
| 2025-06 | 2600 | -77.59 |

Growth against the previous month.

### 9. Revenue ranking

```sql
SELECT p.product_name, SUM(d.quantity*d.unit_price) AS revenue, RANK() OVER (ORDER BY SUM(d.quantity*d.unit_price) DESC) AS revenue_rank FROM products p JOIN order_details d USING(product_id) JOIN orders o USING(order_id) WHERE o.status='Completed' GROUP BY p.product_id, p.product_name ORDER BY revenue_rank;
```

| product_name | revenue | revenue_rank |
|---|---|---|
| Smartphone | 53500 | 1 |
| Mixer Grinder | 11800 | 2 |
| Running Shoes | 9000 | 3 |
| Headphones | 7300 | 4 |
| Water Bottle | 6200 | 5 |
| T-Shirt | 6000 | 6 |

Ranks every sold product.

### 10. Unpaid completed orders

```sql
SELECT o.order_id, c.customer_name, SUM(d.quantity*d.unit_price) AS amount_due FROM orders o JOIN customers c USING(customer_id) JOIN order_details d USING(order_id) WHERE o.status='Completed' AND NOT EXISTS (SELECT 1 FROM payments p WHERE p.order_id=o.order_id) GROUP BY o.order_id, c.customer_name ORDER BY o.order_id;
```

| order_id | customer_name | amount_due |
|---|---|---|
| 512 | Dev | 2600 |

Reconciles orders with payments.

## Business insights
- Completed revenue is 93,800. Electronics brings 64.82% of it, and Smartphone alone 53,500.
- Water Bottle leads in units but not in value, so "top-selling" depends on the measure you choose.
- Four of six customers ordered more than once; Aditi is the most valuable (26,500).
- Monthly revenue is volatile, and June holds a single order, so this sample is too small to call a trend.
- Order 512 (2,600) is completed but has no payment record and should be followed up.

[← All projects](../README.md)
