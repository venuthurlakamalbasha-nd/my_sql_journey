# Text Types: CHAR, VARCHAR, TEXT

**Level:** Beginner  |  **Folder:** `02_Data_Types_And_Constraints`  |  [Examples](../examples/02_string_types.sql) · [Practice](../practice_queries/02_string_types.sql)

## 1. Introduction and definition

`CHAR(n)` is fixed length (up to 255). `VARCHAR(n)` is variable length. `TEXT` holds long text (up to 65,535 bytes).

## 2. Why do we use it?

Right-sized text columns save space and protect data quality.

## 3. Real-world use

`CHAR(2)` for state codes, `VARCHAR(80)` for email, `TEXT` for product descriptions.

## 4. Syntax

```sql
column_name CHAR(2)
column_name VARCHAR(100)
column_name TEXT
```

## 5. Syntax explained

n counts characters, not bytes.

## 6. Sample tables

The examples below create any table they need, so no sample table is required.

## 7. Examples, output and explanation

### Program 04: CHAR trims trailing spaces, VARCHAR keeps them

```sql
DROP TABLE IF EXISTS demo_str;
CREATE TABLE demo_str (c CHAR(6), v VARCHAR(6));
INSERT INTO demo_str VALUES ('ab  ','ab  ');
SELECT CHAR_LENGTH(c) AS char_len, CHAR_LENGTH(v) AS varchar_len FROM demo_str;
DROP TABLE demo_str;
```

**Expected output:**

| char_len | varchar_len |
|---|---|
| 2 | 4 |

**Explanation:** With default settings MySQL removes trailing pad spaces when reading `CHAR`.

### Program 05: Characters versus bytes

```sql
SELECT CHAR_LENGTH('₹100') AS characters_count, LENGTH('₹100') AS bytes_count;
```

**Expected output:**

| characters_count | bytes_count |
|---|---|
| 4 | 6 |

**Explanation:** The rupee sign takes 3 bytes in utf8mb4.

### Program 06: Value too long

```sql
DROP TABLE IF EXISTS demo_code;
CREATE TABLE demo_code (state_code CHAR(2));
INSERT INTO demo_code VALUES ('KAR');
DROP TABLE demo_code;
```

**Actual error:**

```text
ERROR 1406: Data too long for column 'state_code' at row 1
```

**Explanation:** Strict mode rejects data longer than the column.

## 8. Common mistakes

- Making every column `VARCHAR(255)`.
- Storing dates or numbers as text.

## 9. Interview questions

**Q. CHAR vs VARCHAR?**  
CHAR is fixed width, VARCHAR stores only what you give plus a length prefix.

## 10. Practice problems

1. Find the longest employee name.


Solutions: [practice_queries/02_string_types.sql](../practice_queries/02_string_types.sql)
