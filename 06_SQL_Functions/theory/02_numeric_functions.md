# Numeric Functions

**Level:** Beginner  |  **Folder:** `06_SQL_Functions`  |  [Examples](../examples/02_numeric_functions.sql) · [Practice](../practice_queries/02_numeric_functions.sql)

## 1. Introduction and definition

Functions for mathematical work.

## 2. Why do we use it?

Rounding money, bucketing and calculations.

## 3. Real-world use

Invoice rounding, page counts, distance formulas.

## 4. Syntax

```sql
ABS(x) ROUND(x,d) CEIL(x) FLOOR(x) MOD(a,b) POWER(a,b) SQRT(x)
```

## 5. Syntax explained

`ROUND(x,-2)` rounds to hundreds. `CEIL` rounds up, `FLOOR` down.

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

### Program 09: ABS and MOD

```sql
SELECT ABS(-25) AS absolute, MOD(17,5) AS remainder;
```

**Expected output:**

| absolute | remainder |
|---|---|
| 25 | 2 |

**Explanation:** Size without sign; remainder.

### Program 10: ROUND, CEIL, FLOOR

```sql
SELECT ROUND(123.456,2) AS r2, ROUND(123.456,-1) AS r_tens, CEIL(4.1) AS up, FLOOR(4.9) AS down, CEIL(-4.1) AS up_negative;
```

**Expected output:**

| r2 | r_tens | up | down | up_negative |
|---|---|---|---|---|
| 123.46 | 120 | 5 | 4 | -4 |

**Explanation:** Note that `CEIL(-4.1)` is -4.

### Program 11: POWER and SQRT

```sql
SELECT POWER(2,10) AS two_pow_10, SQRT(144) AS root;
```

**Expected output:**

| two_pow_10 | root |
|---|---|
| 1024.0 | 12.0 |

**Explanation:** Both return floating-point values.

### Program 12: On real data

```sql
SELECT product_name, price, ROUND(price/1000,1) AS price_in_thousands, CEIL(stock/12) AS boxes_of_12 FROM products ORDER BY product_id;
```

**Expected output:**

| product_name | price | price_in_thousands | boxes_of_12 |
|---|---|---|---|
| Laptop | 55000.00 | 55.0 | 2 |
| Mouse | 600.00 | 0.6 | 17 |
| Keyboard | 1200.00 | 1.2 | 10 |
| Office Chair | 7500.00 | 7.5 | 3 |
| Desk | 12000.00 | 12.0 | 1 |
| Notebook | 80.00 | 0.1 | 42 |
| Pen Pack | 150.00 | 0.2 | 0 |
| Monitor | 14000.00 | 14.0 | 3 |

**Explanation:** Boxes needed for current stock.

## 8. Common mistakes

- Rounding before summing, which accumulates error.

## 9. Interview questions

**Q. CEIL vs ROUND?**  
CEIL always goes up; ROUND goes to the nearest.

## 10. Practice problems

1. Price per unit rounded to hundreds.

2. Products with odd stock.

3. Square root of each course's credits.


Solutions: [practice_queries/02_numeric_functions.sql](../practice_queries/02_numeric_functions.sql)
