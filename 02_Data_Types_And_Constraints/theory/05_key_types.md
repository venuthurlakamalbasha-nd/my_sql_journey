# Candidate, Composite, Alternate and Surrogate Keys

**Level:** Intermediate  |  **Folder:** `02_Data_Types_And_Constraints`  |  [Examples](../examples/05_key_types.sql) · [Practice](../practice_queries/05_key_types.sql)

## 1. Introduction and definition

- **Candidate key:** a minimal set of columns that can identify a row.
- **Primary key:** the candidate you choose.
- **Alternate key:** the other candidates (declared `UNIQUE`).
- **Composite key:** a key with two or more columns.
- **Surrogate key:** an artificial id with no business meaning. A **natural key** comes from real data.

## 2. Why do we use it?

Good keys keep rows unique and relationships stable.

## 3. Real-world use

`enrollments` uses a surrogate `enrollment_id` and an alternate composite key `(student_id, course_id)`.

## 4. Syntax

```sql
PRIMARY KEY (col1, col2)
UNIQUE (col3, col4)
```

## 5. Syntax explained

Composite keys are declared at table level.

## 6. Sample tables

Load them first: see [DATABASE_SETUP_GUIDE](../../DATABASE_SETUP_GUIDE.md).

**`enrollments`**

| enrollment_id | student_id | course_id | marks |
|---|---|---|---|
| 1 | 1 | 1 | 88 |
| 2 | 1 | 2 | 76 |
| 3 | 2 | 1 | 95 |
| 4 | 2 | 3 | 82 |
| 5 | 3 | 1 | 67 |
| 6 | 3 | 2 | 91 |
| 7 | 3 | 3 | 74 |
| 8 | 4 | 2 | 85 |
| 9 | 4 | 1 | 88 |
| 10 | 5 | 3 | 45 |
| 11 | 5 | 2 | NULL |
| 12 | 6 | 1 | 72 |

## 7. Examples, output and explanation

### Program 15: Composite primary key

```sql
DROP TABLE IF EXISTS demo_seat;
CREATE TABLE demo_seat (show_id INT, seat_no INT, holder VARCHAR(30), PRIMARY KEY (show_id, seat_no));
INSERT INTO demo_seat VALUES (1,1,'Asha'),(1,2,'Ravi'),(2,1,'John');
SELECT * FROM demo_seat ORDER BY show_id, seat_no;
```

**Expected output:**

| show_id | seat_no | holder |
|---|---|---|
| 1 | 1 | Asha |
| 1 | 2 | Ravi |
| 2 | 1 | John |

**Explanation:** Seat 1 may repeat across shows, not inside one show.

### Program 16: Same pair twice

```sql
INSERT INTO demo_seat VALUES (1,1,'Mina');
```

**Actual error:**

```text
ERROR 1062: Duplicate entry '1-1' for key 'demo_seat.PRIMARY'
```

**Explanation:** The pair (1,1) is already taken. (Run the previous program first.)

### Program 17: Test whether a column is a candidate key

```sql
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT student_id) AS distinct_students, COUNT(DISTINCT student_id, course_id) AS distinct_pairs FROM enrollments;
```

**Expected output:**

| total_rows | distinct_students | distinct_pairs |
|---|---|---|
| 12 | 6 | 12 |

**Explanation:** Only the pair is as unique as the rows. Sample data can disprove a key, but only business rules can confirm one.

## 8. Common mistakes

- Using a changeable value such as a phone number as primary key.

## 9. Interview questions

**Q. Surrogate vs natural key?**  
Surrogate is stable and compact; natural carries meaning but may change.

## 10. Practice problems

1. Is employees.email a candidate key in the data?


Solutions: [practice_queries/05_key_types.sql](../practice_queries/05_key_types.sql)
