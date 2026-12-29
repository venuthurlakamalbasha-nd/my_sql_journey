# Arithmetic and Comparison Operators

**Level:** Beginner  |  **Folder:** `04_SQL_Operators`  |  [Examples](../examples/01_arithmetic_comparison.sql) · [Practice](../practice_queries/01_arithmetic_comparison.sql)

## 1. Introduction and definition

Arithmetic operators `+ - * / DIV %` calculate. Comparison operators `= <> != < > <= >=` and `<=>` (MySQL NULL-safe equal) compare and return 1, 0 or NULL.

## 2. Why do we use it?

To compute values and to choose rows.

## 3. Real-world use

Stock value, price filters, discounts.

## 4. Syntax

```sql
SELECT col1 * col2 AS result FROM t WHERE col3 >= value;
```

## 5. Syntax explained

`<>` is standard "not equal"; `!=` is also accepted by MySQL. Division by zero returns NULL.

## 6. Sample tables

Load them first: see [DATABASE_SETUP_GUIDE](../../DATABASE_SETUP_GUIDE.md).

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

### Program 01: Stock value

```sql
SELECT product_name, price * stock AS stock_value FROM products ORDER BY stock_value DESC, product_name;
```

**Expected output:**

| product_name | stock_value |
|---|---|
| Laptop | 825000.00 |
| Monitor | 350000.00 |
| Office Chair | 225000.00 |
| Keyboard | 144000.00 |
| Desk | 120000.00 |
| Mouse | 120000.00 |
| Notebook | 40000.00 |
| Pen Pack | 0.00 |

**Explanation:** Multiplies two columns per row.

### Program 02: Discounted price

```sql
SELECT product_name, price, ROUND(price - price*0.10, 2) AS sale_price FROM products WHERE category='Electronics' ORDER BY price;
```

**Expected output:**

| product_name | price | sale_price |
|---|---|---|
| Mouse | 600.00 | 540.00 |
| Keyboard | 1200.00 | 1080.00 |
| Monitor | 14000.00 | 12600.00 |
| Laptop | 55000.00 | 49500.00 |

**Explanation:** 10% off electronics.

### Program 03: Division, remainder and division by zero

```sql
SELECT 17/5 AS divide, 17 DIV 5 AS int_divide, 17 % 5 AS remainder, 10/0 AS by_zero;
```

**Expected output:**

| divide | int_divide | remainder | by_zero |
|---|---|---|---|
| 3.4000 | 3 | 2 | NULL |

**Explanation:** `DIV` drops the fraction; dividing by zero gives NULL.

### Program 04: Greater than

```sql
SELECT product_name, price FROM products WHERE price > 10000 ORDER BY price;
```

**Expected output:**

| product_name | price |
|---|---|
| Desk | 12000.00 |
| Monitor | 14000.00 |
| Laptop | 55000.00 |

**Explanation:** Strictly above 10000.

### Program 05: Not equal

```sql
SELECT product_name, category FROM products WHERE category <> 'Electronics' ORDER BY product_id;
```

**Expected output:**

| product_name | category |
|---|---|
| Office Chair | Furniture |
| Desk | Furniture |
| Notebook | Stationery |
| Pen Pack | Stationery |

**Explanation:** All other categories.

### Program 06: Comparing with NULL

```sql
SELECT NULL = NULL AS equals_result, NULL <=> NULL AS null_safe_result;
```

**Expected output:**

| equals_result | null_safe_result |
|---|---|
| NULL | 1 |

**Explanation:** Ordinary `=` with NULL is unknown (NULL); `<=>` returns 1.

## 8. Common mistakes

- Writing `price = NULL`.
- `=<` instead of `<=`.

## 9. Interview questions

**Q. What does 5 + NULL return?**  
NULL, because an unknown value makes the result unknown.

## 10. Practice problems

1. Products with fewer than 20 units.

2. Price including 18% tax.

3. Products priced exactly 600.

4. Even product ids.

5. Value of units in stock per product under 50000.


Solutions: [practice_queries/01_arithmetic_comparison.sql](../practice_queries/01_arithmetic_comparison.sql)
