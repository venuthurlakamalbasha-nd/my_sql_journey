# CROSS JOIN

**Level:** Intermediate  |  **Folder:** `08_SQL_Joins`  |  [Examples](../examples/04_cross_join.sql) · [Practice](../practice_queries/04_cross_join.sql)

## 1. Introduction and definition

Returns every combination of rows (Cartesian product).

## 2. Why do we use it?

To generate grids.

## 3. Real-world use

All size and colour combinations; a calendar of every product per month.

## 4. Syntax

```sql
SELECT cols FROM a CROSS JOIN b;
```

## 5. Syntax explained

Result rows = rows in a × rows in b.

## Key comparisons and diagrams

```text
 {1,2} x {x,y}  ->  1x 1y 2x 2y
```

## 6. Sample tables

Load them first: see [DATABASE_SETUP_GUIDE](../../DATABASE_SETUP_GUIDE.md).

**`courses`**

| course_id | course_name | credits |
|---|---|---|
| 1 | SQL Fundamentals | 3 |
| 2 | Python Programming | 4 |
| 3 | Statistics | 3 |
| 4 | Machine Learning | 4 |

## 7. Examples, output and explanation

### Program 10: Small grid

```sql
SELECT s.size_name, c.colour FROM (SELECT 'S' AS size_name UNION ALL SELECT 'M') s CROSS JOIN (SELECT 'Red' AS colour UNION ALL SELECT 'Blue') c ORDER BY s.size_name, c.colour;
```

**Expected output:**

| size_name | colour |
|---|---|
| M | Blue |
| M | Red |
| S | Blue |
| S | Red |

**Explanation:** 2 × 2 = 4 rows.

### Program 11: Count combinations

```sql
SELECT COUNT(*) AS combinations FROM students CROSS JOIN courses;
```

**Expected output:**

| combinations |
|---|
| 28 |

**Explanation:** 7 × 4.

### Program 12: Missing enrollments

```sql
SELECT s.student_name, c.course_name FROM students s CROSS JOIN courses c LEFT JOIN enrollments e ON e.student_id=s.student_id AND e.course_id=c.course_id WHERE e.enrollment_id IS NULL AND s.student_id<=3 ORDER BY s.student_id, c.course_id;
```

**Expected output:**

| student_name | course_name |
|---|---|
| Aarav | Statistics |
| Aarav | Machine Learning |
| Bhavya | Python Programming |
| Bhavya | Machine Learning |
| Charan | Machine Learning |

**Explanation:** Courses each student has not taken.

## 8. Common mistakes

- Accidental cross joins on large tables.

## 9. Interview questions

**Q. When is CROSS JOIN useful?**  
Generating all combinations, then left joining facts to find gaps.

## 10. Practice problems

1. Departments × the values 2024 and 2025.


Solutions: [practice_queries/04_cross_join.sql](../practice_queries/04_cross_join.sql)
