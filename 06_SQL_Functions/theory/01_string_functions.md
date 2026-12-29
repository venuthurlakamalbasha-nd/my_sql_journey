# String Functions

**Level:** Beginner  |  **Folder:** `06_SQL_Functions`  |  [Examples](../examples/01_string_functions.sql) · [Practice](../practice_queries/01_string_functions.sql)

## 1. Introduction and definition

Functions that examine or transform text.

## 2. Why do we use it?

To clean, combine and search text.

## 3. Real-world use

Building full labels, masking emails, standardising input.

## 4. Syntax

```sql
CONCAT(a,b)  LENGTH(s)  CHAR_LENGTH(s)  UPPER(s)  LOWER(s)
SUBSTRING(s,start,len)  LEFT(s,n)  RIGHT(s,n)
TRIM(s)  LTRIM(s)  RTRIM(s)  REPLACE(s,from,to)  REVERSE(s)
INSTR(s,sub)  LOCATE(sub,s[,start])
```

## 5. Syntax explained

Positions start at 1. `LENGTH` counts bytes, `CHAR_LENGTH` counts characters. `INSTR` and `LOCATE` take arguments in opposite order.

## 6. Sample tables

Load them first: see [DATABASE_SETUP_GUIDE](../../DATABASE_SETUP_GUIDE.md).

**`employees`**

| employee_id | employee_name | email | department_id | manager_id | salary | hire_date | city |
|---|---|---|---|---|---|---|---|
| 1 | Anita Rao | anita@example.com | 1 | NULL | 120000.00 | 2019-03-15 | Bengaluru |
| 2 | Rahul Sharma | rahul@example.com | 1 | 1 | 85000.00 | 2021-07-01 | Bengaluru |
| 3 | Kamal Basha | kamal@example.com | 2 | 1 | 70000.00 | 2023-01-10 | Anantapur |
| 4 | Priya Nair | priya@example.com | 2 | 3 | 65000.00 | 2022-11-20 | Hyderabad |
| 5 | Vikram Singh | vikram@example.com | 3 | 1 | 90000.00 | 2020-05-25 | Mumbai |
| 6 | Sneha Iyer | sneha@example.com | 3 | 5 | 55000.00 | 2023-06-05 | Chennai |
| 7 | Arjun Reddy | arjun@example.com | 1 | 2 | 85000.00 | 2022-02-14 | Hyderabad |
| 8 | Meera Das | meera@example.com | 4 | 1 | 60000.00 | 2021-09-30 | NULL |
| 9 | Farhan Ali | farhan@example.com | 3 | 5 | 55000.00 | 2024-01-08 | Mumbai |
| 10 | Divya Menon | divya@example.com | 2 | 3 | 72000.00 | 2024-03-18 | Bengaluru |
| 11 | Suresh Kumar | suresh@example.com | 1 | 2 | 78000.00 | 2023-08-21 | Chennai |
| 12 | Neha Gupta | neha@example.com | NULL | 1 | 50000.00 | 2024-07-01 | Delhi |

## 7. Examples, output and explanation

### Program 01: CONCAT

```sql
SELECT CONCAT(employee_name,' <',email,'>') AS contact FROM employees WHERE employee_id<=3 ORDER BY employee_id;
```

**Expected output:**

| contact |
|---|
| Anita Rao <anita@example.com> |
| Rahul Sharma <rahul@example.com> |
| Kamal Basha <kamal@example.com> |

**Explanation:** Joins strings. Any NULL argument gives NULL.

### Program 02: LENGTH and CHAR_LENGTH

```sql
SELECT LENGTH('Kamal') AS len_bytes, CHAR_LENGTH('Kamal') AS len_chars, LENGTH('é') AS bytes_e, CHAR_LENGTH('é') AS chars_e;
```

**Expected output:**

| len_bytes | len_chars | bytes_e | chars_e |
|---|---|---|---|
| 5 | 5 | 2 | 1 |

**Explanation:** They differ for multi-byte characters.

### Program 03: UPPER and LOWER

```sql
SELECT UPPER(employee_name) AS upper_name, LOWER(city) AS lower_city FROM employees WHERE employee_id=3;
```

**Expected output:**

| upper_name | lower_city |
|---|---|
| KAMAL BASHA | anantapur |

**Explanation:** Changes case in the result only.

### Program 04: SUBSTRING, LEFT, RIGHT

```sql
SELECT SUBSTRING('DATABASE',5,4) AS sub, LEFT('DATABASE',4) AS left4, RIGHT('DATABASE',4) AS right4;
```

**Expected output:**

| sub | left4 | right4 |
|---|---|---|
| BASE | DATA | BASE |

**Explanation:** Cuts pieces of a string.

### Program 05: TRIM, LTRIM, RTRIM

```sql
SELECT CONCAT('[',TRIM('  sql  '),']') AS both_sides, CONCAT('[',LTRIM('  sql  '),']') AS left_side, CONCAT('[',RTRIM('  sql  '),']') AS right_side;
```

**Expected output:**

| both_sides | left_side | right_side |
|---|---|---|
| [sql] | [sql  ] | [  sql] |

**Explanation:** Brackets make the spaces visible.

### Program 06: REPLACE and REVERSE

```sql
SELECT REPLACE('2025-01-31','-','/') AS replaced, REVERSE('stressed') AS reversed;
```

**Expected output:**

| replaced | reversed |
|---|---|
| 2025/01/31 | desserts |

**Explanation:** Substitutes text; reverses text.

### Program 07: INSTR and LOCATE

```sql
SELECT INSTR('kamal@example.com','@') AS instr_at, LOCATE('a','banana') AS first_a, LOCATE('a','banana',3) AS next_a;
```

**Expected output:**

| instr_at | first_a | next_a |
|---|---|---|
| 6 | 2 | 4 |

**Explanation:** Returns the position, or 0 when not found.

### Program 08: Extract the email user name

```sql
SELECT employee_name, SUBSTRING(email,1,INSTR(email,'@')-1) AS user_name FROM employees WHERE department_id=2 ORDER BY employee_id;
```

**Expected output:**

| employee_name | user_name |
|---|---|
| Kamal Basha | kamal |
| Priya Nair | priya |
| Divya Menon | divya |

**Explanation:** Combines two functions. `SUBSTRING_INDEX(email,'@',1)` is a MySQL shortcut.

## 8. Common mistakes

- Using `+` to join strings; in MySQL `+` adds numbers.

## 9. Interview questions

**Q. How do you join values that may be NULL?**  
`CONCAT_WS(sep, ...)` skips NULLs, or wrap each in `COALESCE`.

## 10. Practice problems

1. Initial letter of each student.

2. Names longer than 11 characters.

3. First names only.


Solutions: [practice_queries/01_string_functions.sql](../practice_queries/01_string_functions.sql)
