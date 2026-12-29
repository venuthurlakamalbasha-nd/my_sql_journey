# Numeric Types: INT, BIGINT, FLOAT, DOUBLE, DECIMAL, BOOLEAN

**Level:** Beginner  |  **Folder:** `02_Data_Types_And_Constraints`  |  [Examples](../examples/01_numeric_types.sql) · [Practice](../practice_queries/01_numeric_types.sql)

## 1. Introduction and definition

`INT` (4 bytes, about ±2.1 billion) and `BIGINT` (8 bytes) store whole numbers. `FLOAT` and `DOUBLE` store approximate decimals. `DECIMAL(p,s)` stores exact decimals: p total digits, s after the point. `BOOLEAN` in MySQL is a synonym for `TINYINT(1)`.

## 2. Why do we use it?

The type controls range, accuracy and storage. Money must be exact.

## 3. Real-world use

`DECIMAL` for salaries and prices, `BIGINT` for transaction ids, `DOUBLE` for sensor readings, `BOOLEAN` for flags.

## 4. Syntax

```sql
column_name INT
column_name DECIMAL(10,2)
column_name BOOLEAN
```

## 5. Syntax explained

`DECIMAL(10,2)` allows up to 99999999.99.

## 6. Sample tables

The examples below create any table they need, so no sample table is required.

## 7. Examples, output and explanation

### Program 01: Exact versus approximate

```sql
DROP TABLE IF EXISTS demo_num;
CREATE TABLE demo_num (d DOUBLE, x DECIMAL(10,2));
INSERT INTO demo_num VALUES (0.1,0.10),(0.2,0.20);
SELECT SUM(d) AS double_sum, SUM(x) AS decimal_sum, SUM(d)=0.3 AS double_equals_03, SUM(x)=0.3 AS decimal_equals_03 FROM demo_num;
DROP TABLE demo_num;
```

**Expected output:**

| double_sum | decimal_sum | double_equals_03 | decimal_equals_03 |
|---|---|---|---|
| 0.30000000000000004 | 0.30 | 0 | 1 |

**Explanation:** The floating-point sum is not exactly 0.3; the decimal sum is.

### Program 02: BOOLEAN is a tiny integer

```sql
DROP TABLE IF EXISTS demo_flag;
CREATE TABLE demo_flag (id INT, is_active BOOLEAN);
INSERT INTO demo_flag VALUES (1,TRUE),(2,FALSE);
SELECT id, is_active FROM demo_flag ORDER BY id;
DROP TABLE demo_flag;
```

**Expected output:**

| id | is_active |
|---|---|
| 1 | 1 |
| 2 | 0 |

**Explanation:** `TRUE` is stored as 1 and `FALSE` as 0 (MySQL-specific; PostgreSQL has a real boolean type).

### Program 03: INT overflow

```sql
DROP TABLE IF EXISTS demo_big;
CREATE TABLE demo_big (small_id INT, big_id BIGINT);
INSERT INTO demo_big VALUES (1, 3000000000);
INSERT INTO demo_big VALUES (3000000000, 1);
SELECT * FROM demo_big;
DROP TABLE demo_big;
```

**Actual error:**

```text
ERROR 1264: Out of range value for column 'small_id' at row 1
```

| small_id | big_id |
|---|---|
| 1 | 3000000000 |

**Explanation:** 3 billion fits `BIGINT` but not `INT`; strict mode rejects it.

## 8. Common mistakes

- Using `FLOAT` for money.
- `DECIMAL(5,2)` cannot hold 1000.00 (only 3 digits before the point).

## 9. Interview questions

**Q. DECIMAL vs DOUBLE?**  
DECIMAL is exact; DOUBLE is approximate and faster for scientific work.

## 10. Practice problems

1. Divide 7 by 2 and show both normal and integer division.

2. Cast 45.678 to DECIMAL(6,1).


Solutions: [practice_queries/01_numeric_types.sql](../practice_queries/01_numeric_types.sql)
