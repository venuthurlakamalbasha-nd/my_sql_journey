# One-to-One, One-to-Many, Many-to-Many, Keys and Integrity

**Level:** Intermediate  |  **Folder:** `13_Database_Design`  |  [Examples](../examples/02_relationships.sql) · [Practice](../practice_queries/02_relationships.sql)

## 1. Introduction and definition

- **1:1** one row matches at most one row (user and passport).
- **1:N** one row matches many (department and employees).
- **M:N** many match many (students and courses), solved with a **junction table**.

## 2. Why do we use it?

Cardinality decides where foreign keys go.

## 3. Real-world use

Enrollment systems, shopping carts.

## 4. Syntax

```sql
1:1  child FK declared UNIQUE (or FK = PK)
1:N  FK on the "many" side
M:N  junction table with two FKs and a composite key
```

## 5. Syntax explained

Referential integrity is enforced by foreign keys with `ON DELETE` / `ON UPDATE` actions: RESTRICT (default), CASCADE, SET NULL.

## Key comparisons and diagrams

```mermaid
erDiagram
    USER ||--o| PASSPORT : has
    DEPARTMENT ||--o{ EMPLOYEE : employs
    STUDENT ||--o{ ENROLLMENT : makes
    COURSE ||--o{ ENROLLMENT : receives
```

## 6. Sample tables

Load them first: see [DATABASE_SETUP_GUIDE](../../DATABASE_SETUP_GUIDE.md).

**`students`**

| student_id | student_name | city | age | admission_date |
|---|---|---|---|---|
| 1 | Aarav | Bengaluru | 21 | 2023-08-01 |
| 2 | Bhavya | Anantapur | 20 | 2023-08-01 |
| 3 | Charan | Hyderabad | 22 | 2022-08-01 |
| 4 | Deepika | Chennai | 21 | 2023-08-01 |
| 5 | Eshan | NULL | 23 | 2022-08-01 |
| 6 | Fathima | Bengaluru | 20 | 2024-08-01 |
| 7 | Gokul | Anantapur | 19 | 2024-08-01 |

**`courses`**

| course_id | course_name | credits |
|---|---|---|
| 1 | SQL Fundamentals | 3 |
| 2 | Python Programming | 4 |
| 3 | Statistics | 3 |
| 4 | Machine Learning | 4 |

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

### Program 04: One-to-one

```sql
DROP TABLE IF EXISTS demo_passport, demo_person;
CREATE TABLE demo_person (person_id INT PRIMARY KEY, name VARCHAR(30));
CREATE TABLE demo_passport (person_id INT PRIMARY KEY, passport_code VARCHAR(20) NOT NULL UNIQUE, FOREIGN KEY (person_id) REFERENCES demo_person(person_id) ON DELETE CASCADE);
INSERT INTO demo_person VALUES (1,'Ravi'),(2,'Mina');
INSERT INTO demo_passport VALUES (1,'SAMPLE-001');
SELECT p.name, q.passport_code FROM demo_person p LEFT JOIN demo_passport q USING(person_id) ORDER BY p.person_id;
```

**Expected output:**

| name | passport_code |
|---|---|
| Ravi | SAMPLE-001 |
| Mina | NULL |

**Explanation:** Using the parent key as the child primary key guarantees at most one.

### Program 05: Many-to-many through a junction table

```sql
SELECT s.student_name, c.course_name FROM enrollments e JOIN students s USING(student_id) JOIN courses c USING(course_id) WHERE s.student_id IN (1,2) ORDER BY s.student_id, c.course_id;
```

**Expected output:**

| student_name | course_name |
|---|---|
| Aarav | SQL Fundamentals |
| Aarav | Python Programming |
| Bhavya | SQL Fundamentals |
| Bhavya | Statistics |

**Explanation:** `enrollments` resolves the relationship.

### Program 06: ON DELETE CASCADE

```sql
DELETE FROM demo_person WHERE person_id=1;
SELECT COUNT(*) AS passports_left FROM demo_passport;
DROP TABLE demo_passport, demo_person;
```

**Expected output:**

| passports_left |
|---|
| 0 |

**Explanation:** Deleting the parent removes the child. (Run the one-to-one program first.)

### Program 07: RESTRICT protects parents

```sql
DELETE FROM departments WHERE department_id=1;
```

**Actual error:**

```text
ERROR 1451: Cannot delete or update a parent row: a foreign key constraint fails (`sql_journey`.`employees`, CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`))
```

**Explanation:** Employees still refer to department 1.

## 8. Common mistakes

- Modelling M:N with columns such as course1, course2.

## 9. Interview questions

**Q. How do you implement many-to-many?**  
A junction table whose two foreign keys form a unique pair.

## 10. Practice problems

1. Students per course.


Solutions: [practice_queries/02_relationships.sql](../practice_queries/02_relationships.sql)
