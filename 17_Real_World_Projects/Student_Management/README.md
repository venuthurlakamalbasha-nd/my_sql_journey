# Student Management Database

## Introduction and business problem
A college needs to register students, record enrollments and marks, and find toppers and students needing help.

## How to run
1. Run [01_schema_and_data.sql](01_schema_and_data.sql) (creates the `proj_student` database).
2. Run [02_analysis_queries.sql](02_analysis_queries.sql).

## Design note
`marks` holds one row per enrollment per exam type, so new exam types need no new columns.

## ER diagram
```mermaid
erDiagram
    departments ||--o{ students : has
    departments ||--o{ courses : offers
    students ||--o{ enrollments : makes
    courses ||--o{ enrollments : receives
    enrollments ||--o{ marks : scored
```

## Database schema
**courses**

| column | type | key | nullable |
|---|---|---|---|
| course_id | int | PRI | NO |
| course_name | varchar(50) |  | NO |
| department_id | int | MUL | NO |

**departments**

| column | type | key | nullable |
|---|---|---|---|
| department_id | int | PRI | NO |
| department_name | varchar(40) | UNI | NO |

**enrollments**

| column | type | key | nullable |
|---|---|---|---|
| enrollment_id | int | PRI | NO |
| student_id | int | MUL | NO |
| course_id | int | MUL | NO |

**marks**

| column | type | key | nullable |
|---|---|---|---|
| enrollment_id | int | PRI | NO |
| exam_type | varchar(10) | PRI | NO |
| score | int |  | NO |

**students**

| column | type | key | nullable |
|---|---|---|---|
| student_id | int | PRI | NO |
| student_name | varchar(50) |  | NO |
| email | varchar(60) | UNI | NO |
| department_id | int | MUL | NO |
| registered_on | date |  | NO |

## CREATE TABLE statements
The INSERT statements are in [01_schema_and_data.sql](01_schema_and_data.sql).

```sql
CREATE TABLE departments (department_id INT PRIMARY KEY, department_name VARCHAR(40) NOT NULL UNIQUE);

CREATE TABLE students (student_id INT AUTO_INCREMENT PRIMARY KEY, student_name VARCHAR(50) NOT NULL, email VARCHAR(60) NOT NULL UNIQUE, department_id INT NOT NULL, registered_on DATE NOT NULL,
  FOREIGN KEY (department_id) REFERENCES departments(department_id));

CREATE TABLE courses (course_id INT PRIMARY KEY, course_name VARCHAR(50) NOT NULL, department_id INT NOT NULL, FOREIGN KEY (department_id) REFERENCES departments(department_id));

CREATE TABLE enrollments (enrollment_id INT AUTO_INCREMENT PRIMARY KEY, student_id INT NOT NULL, course_id INT NOT NULL, UNIQUE (student_id, course_id),
  FOREIGN KEY (student_id) REFERENCES students(student_id), FOREIGN KEY (course_id) REFERENCES courses(course_id));

CREATE TABLE marks (enrollment_id INT, exam_type VARCHAR(10) CHECK (exam_type IN ('Internal','Final')), score INT NOT NULL CHECK (score BETWEEN 0 AND 100),
  PRIMARY KEY (enrollment_id, exam_type), FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id));
```

## Sample data
**courses**

| course_id | course_name | department_id |
|---|---|---|
| 1 | Database Systems | 1 |
| 2 | Operating Systems | 1 |
| 3 | Digital Electronics | 2 |
| 4 | Thermodynamics | 3 |

**departments**

| department_id | department_name |
|---|---|
| 1 | CSE |
| 2 | ECE |
| 3 | MECH |

**enrollments**

| enrollment_id | student_id | course_id |
|---|---|---|
| 1 | 1 | 1 |
| 2 | 1 | 2 |
| 3 | 2 | 1 |
| 4 | 2 | 2 |
| 5 | 3 | 1 |
| 6 | 4 | 3 |
| 7 | 4 | 1 |
| 8 | 5 | 3 |
| 9 | 6 | 4 |

**marks**

| enrollment_id | exam_type | score |
|---|---|---|
| 1 | Final | 88 |
| 1 | Internal | 82 |
| 2 | Final | 79 |
| 2 | Internal | 75 |
| 3 | Final | 94 |
| 3 | Internal | 91 |
| 4 | Final | 89 |
| 4 | Internal | 85 |
| 5 | Final | 44 |
| 5 | Internal | 58 |
| 6 | Final | 83 |
| 6 | Internal | 78 |

*18 rows in total; first 12 shown.*

**students**

| student_id | student_name | email | department_id | registered_on |
|---|---|---|---|---|
| 1 | Harsha | harsha@example.com | 1 | 2023-08-01 |
| 2 | Indu | indu@example.com | 1 | 2023-08-02 |
| 3 | Jeevan | jeevan@example.com | 1 | 2023-08-02 |
| 4 | Keerthi | keerthi@example.com | 2 | 2023-08-03 |
| 5 | Lokesh | lokesh@example.com | 2 | 2023-08-04 |
| 6 | Manasa | manasa@example.com | 3 | 2023-08-05 |

## Queries, outputs and explanations
### 1. Student registration

```sql
START TRANSACTION;
INSERT INTO students (student_name,email,department_id,registered_on) VALUES ('Nandu','nandu@example.com',3,'2024-08-01');
SELECT student_name, department_id, registered_on FROM students WHERE email='nandu@example.com';
ROLLBACK;
```

| student_name | department_id | registered_on |
|---|---|---|
| Nandu | 3 | 2024-08-01 |

Registers a student and rolls back so the script can be re-run.

### 2. Course enrollment

```sql
START TRANSACTION;
INSERT INTO enrollments (student_id,course_id) VALUES (6,1);
SELECT s.student_name, c.course_name FROM enrollments e JOIN students s USING(student_id) JOIN courses c USING(course_id) WHERE s.student_id=6 ORDER BY c.course_id;
ROLLBACK;
```

| student_name | course_name |
|---|---|
| Manasa | Database Systems |
| Manasa | Thermodynamics |

The unique key prevents enrolling twice.

### 3. Student-wise marks

```sql
SELECT s.student_name, c.course_name, SUM(CASE WHEN m.exam_type='Internal' THEN m.score END) AS internal_score, SUM(CASE WHEN m.exam_type='Final' THEN m.score END) AS final_score FROM students s JOIN enrollments e USING(student_id) JOIN courses c USING(course_id) JOIN marks m USING(enrollment_id) GROUP BY s.student_id, s.student_name, c.course_id, c.course_name ORDER BY s.student_id, c.course_id;
```

| student_name | course_name | internal_score | final_score |
|---|---|---|---|
| Harsha | Database Systems | 82 | 88 |
| Harsha | Operating Systems | 75 | 79 |
| Indu | Database Systems | 91 | 94 |
| Indu | Operating Systems | 85 | 89 |
| Jeevan | Database Systems | 58 | 44 |
| Keerthi | Database Systems | 69 | 73 |
| Keerthi | Digital Electronics | 78 | 83 |
| Lokesh | Digital Electronics | 36 | 41 |
| Manasa | Thermodynamics | 88 | 90 |

Pivots exam types into columns.

### 4. Department-wise student count

```sql
SELECT d.department_name, COUNT(s.student_id) AS students_count FROM departments d LEFT JOIN students s USING(department_id) GROUP BY d.department_id, d.department_name ORDER BY students_count DESC, d.department_name;
```

| department_name | students_count |
|---|---|
| CSE | 3 |
| ECE | 2 |
| MECH | 1 |

Counts students per department.

### 5. Highest-scoring student per course

```sql
WITH t AS (SELECT e.course_id, e.student_id, AVG(m.score) AS avg_score FROM enrollments e JOIN marks m USING(enrollment_id) GROUP BY e.course_id, e.student_id), r AS (SELECT t.*, RANK() OVER (PARTITION BY course_id ORDER BY avg_score DESC) AS k FROM t) SELECT c.course_name, s.student_name, ROUND(r.avg_score,2) AS avg_score FROM r JOIN courses c USING(course_id) JOIN students s USING(student_id) WHERE r.k=1 ORDER BY c.course_id;
```

| course_name | student_name | avg_score |
|---|---|---|
| Database Systems | Indu | 92.50 |
| Operating Systems | Indu | 87.00 |
| Digital Electronics | Keerthi | 80.50 |
| Thermodynamics | Manasa | 89.00 |

Ranks within each course.

### 6. Average marks per course

```sql
SELECT c.course_name, ROUND(AVG(m.score),2) AS average_score FROM courses c JOIN enrollments e USING(course_id) JOIN marks m USING(enrollment_id) GROUP BY c.course_id, c.course_name ORDER BY average_score DESC;
```

| course_name | average_score |
|---|---|
| Thermodynamics | 89.00 |
| Operating Systems | 82.00 |
| Database Systems | 74.88 |
| Digital Electronics | 59.50 |

Average over internal and final scores.

### 7. Ranking students

```sql
SELECT s.student_name, ROUND(AVG(m.score),2) AS average_score, DENSE_RANK() OVER (ORDER BY AVG(m.score) DESC) AS overall_rank FROM students s JOIN enrollments e USING(student_id) JOIN marks m USING(enrollment_id) GROUP BY s.student_id, s.student_name ORDER BY overall_rank, s.student_name;
```

| student_name | average_score | overall_rank |
|---|---|---|
| Indu | 89.75 | 1 |
| Manasa | 89.00 | 2 |
| Harsha | 81.00 | 3 |
| Keerthi | 75.75 | 4 |
| Jeevan | 51.00 | 5 |
| Lokesh | 38.50 | 6 |

Overall merit list.

### 8. Students needing support

```sql
SELECT DISTINCT s.student_name, c.course_name, m.score FROM students s JOIN enrollments e USING(student_id) JOIN courses c USING(course_id) JOIN marks m USING(enrollment_id) WHERE m.exam_type='Final' AND m.score < 50 ORDER BY m.score;
```

| student_name | course_name | score |
|---|---|---|
| Lokesh | Digital Electronics | 41 |
| Jeevan | Database Systems | 44 |

Final score below 50.

## Business insights
- CSE has the most students (3 of 6).
- Indu ranks first overall (89.75), followed by Manasa (89.00).
- Digital Electronics has the lowest course average (59.50).
- Jeevan and Lokesh scored below 50 in a final exam and are candidates for support.

[← All projects](../README.md)
