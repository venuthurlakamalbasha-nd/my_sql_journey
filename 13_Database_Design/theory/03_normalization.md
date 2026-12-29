# Normalisation: 1NF, 2NF, 3NF, BCNF and Denormalisation

**Level:** Advanced  |  **Folder:** `13_Database_Design`  |  [Examples](../examples/03_normalization.sql) · [Practice](../practice_queries/03_normalization.sql)

## 1. Introduction and definition

Normalisation removes redundancy step by step. A **functional dependency** X → Y means X determines Y.
- **1NF:** atomic values, no repeating groups, rows identifiable.
- **2NF:** 1NF and no non-key column depends on only part of a composite key.
- **3NF:** 2NF and no non-key column depends on another non-key column.
- **BCNF:** in every non-trivial dependency X → Y, X is a superkey.
- **Denormalisation:** adding controlled redundancy to speed up reads.

## 2. Why do we use it?

To avoid insert, update and delete anomalies.

## 3. Real-world use

Transaction systems are normalised; reporting warehouses are often denormalised.

## 4. Syntax

```sql
Split a table along its dependencies, then connect the parts with keys.
```

## 5. Syntax explained

Each split must be lossless: a join rebuilds the original rows.

## Key comparisons and diagrams

**Unnormalised:** `order(order_id, customer, city, items='Pen,Book')`

**1NF:** one row per item: `(order_id, item, qty, customer, city)`, key `(order_id, item)`

**2NF:** `order_lines(order_id, item, qty)` and `orders(order_id, customer, city)`

**3NF:** `orders(order_id, customer_id)` and `customers(customer_id, customer, city)`

**BCNF example:** `teaching(student, subject, teacher)` where each teacher teaches one subject. `teacher → subject` but teacher is not a superkey. Split into `teacher_subject(teacher, subject)` and `student_teacher(student, teacher)`. The rule "one teacher per student per subject" must then be checked separately, which is the known cost of this decomposition.

## 6. Sample tables

The examples below create any table they need, so no sample table is required.

## 7. Examples, output and explanation

### Program 08: A badly designed table and its anomaly

```sql
DROP TABLE IF EXISTS demo_flat;
CREATE TABLE demo_flat (order_id INT, item VARCHAR(20), customer VARCHAR(20), city VARCHAR(20), PRIMARY KEY (order_id, item));
INSERT INTO demo_flat VALUES (1,'Pen','Asha','Pune'),(1,'Book','Asha','Pune'),(2,'Pen','Asha','Pune');
UPDATE demo_flat SET city='Delhi' WHERE order_id=1;
SELECT DISTINCT customer, city FROM demo_flat ORDER BY city;
```

**Expected output:**

| customer | city |
|---|---|
| Asha | Delhi |
| Asha | Pune |

**Explanation:** One customer now has two cities: an update anomaly.

### Program 09: Normalise into 3NF

```sql
DROP TABLE IF EXISTS demo_line, demo_ord, demo_cust;
CREATE TABLE demo_cust (customer_id INT PRIMARY KEY, customer VARCHAR(20), city VARCHAR(20));
CREATE TABLE demo_ord (order_id INT PRIMARY KEY, customer_id INT, FOREIGN KEY (customer_id) REFERENCES demo_cust(customer_id));
CREATE TABLE demo_line (order_id INT, item VARCHAR(20), PRIMARY KEY (order_id,item), FOREIGN KEY (order_id) REFERENCES demo_ord(order_id));
INSERT INTO demo_cust VALUES (1,'Asha','Pune');
INSERT INTO demo_ord VALUES (1,1),(2,1);
INSERT INTO demo_line VALUES (1,'Pen'),(1,'Book'),(2,'Pen');
UPDATE demo_cust SET city='Delhi' WHERE customer_id=1;
SELECT l.order_id, l.item, c.customer, c.city FROM demo_line l JOIN demo_ord o USING(order_id) JOIN demo_cust c USING(customer_id) ORDER BY l.order_id, l.item;
```

**Expected output:**

| order_id | item | customer | city |
|---|---|---|---|
| 1 | Book | Asha | Delhi |
| 1 | Pen | Asha | Delhi |
| 2 | Pen | Asha | Delhi |

**Explanation:** The city is stored once, so it cannot disagree.

### Program 10: Denormalised summary table

```sql
DROP TABLE IF EXISTS demo_summary;
CREATE TABLE demo_summary AS SELECT customer_id, COUNT(*) AS order_count FROM demo_ord GROUP BY customer_id;
SELECT * FROM demo_summary;
DROP TABLE demo_summary, demo_line, demo_ord, demo_cust, demo_flat;
```

**Expected output:**

| customer_id | order_count |
|---|---|
| 1 | 2 |

**Explanation:** Fast to read, but must be refreshed when orders change. (Run the previous programs first.)

## 8. Common mistakes

- Splitting tables so far that simple queries need many joins without benefit.

## 9. Interview questions

**Q. 3NF vs BCNF?**  
3NF allows X → Y when Y is part of a candidate key; BCNF does not.

## 10. Practice problems

1. Why is order_items.unit_price not redundant with products.price? Show both for order 1006.


Solutions: [practice_queries/03_normalization.sql](../practice_queries/03_normalization.sql)
