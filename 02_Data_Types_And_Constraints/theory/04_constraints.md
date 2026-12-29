# Constraints: NOT NULL, UNIQUE, PRIMARY KEY, FOREIGN KEY, CHECK, DEFAULT, AUTO_INCREMENT

**Level:** Beginner  |  **Folder:** `02_Data_Types_And_Constraints`  |  [Examples](../examples/04_constraints.sql) · [Practice](../practice_queries/04_constraints.sql)

## 1. Introduction and definition

A **constraint** is a rule on a column or table that the database enforces on every insert and update.

## 2. Why do we use it?

Bad data is stopped at the source, whichever application writes it.

## 3. Real-world use

Unique emails, non-negative stock, orders that must belong to real customers.

## 4. Syntax

```sql
CREATE TABLE t (
  id INT AUTO_INCREMENT PRIMARY KEY,
  email VARCHAR(80) NOT NULL UNIQUE,
  age INT CHECK (age >= 18),
  status VARCHAR(10) DEFAULT 'new',
  dept_id INT,
  FOREIGN KEY (dept_id) REFERENCES departments(department_id)
);
```

## 5. Syntax explained

`CHECK` is enforced from MySQL 8.0.16. `AUTO_INCREMENT` is MySQL syntax (PostgreSQL: `GENERATED ... AS IDENTITY`; SQL Server: `IDENTITY`; SQLite: `INTEGER PRIMARY KEY`).

## Key comparisons and diagrams

| Comparison | Difference |
|---|---|
| PRIMARY KEY vs UNIQUE | One primary key per table, never NULL. Many unique keys allowed, and they accept several NULLs in MySQL. |
| PRIMARY KEY vs FOREIGN KEY | Primary identifies rows here; foreign refers to a key in another (or the same) table. |
| NOT NULL vs DEFAULT | NOT NULL forbids NULL; DEFAULT supplies a value only when the column is left out. |

## 6. Sample tables

The examples below create any table they need, so no sample table is required.

## 7. Examples, output and explanation

### Program 10: DEFAULT and AUTO_INCREMENT

```sql
DROP TABLE IF EXISTS demo_member;
CREATE TABLE demo_member (member_id INT AUTO_INCREMENT PRIMARY KEY, email VARCHAR(80) NOT NULL UNIQUE, age INT CHECK (age >= 18), status VARCHAR(10) DEFAULT 'new');
INSERT INTO demo_member (email, age) VALUES ('a@x.com', 22), ('b@x.com', 30);
INSERT INTO demo_member (email, age, status) VALUES ('c@x.com', 25, NULL);
SELECT * FROM demo_member ORDER BY member_id;
```

**Expected output:**

| member_id | email | age | status |
|---|---|---|---|
| 1 | a@x.com | 22 | new |
| 2 | b@x.com | 30 | new |
| 3 | c@x.com | 25 | NULL |

**Explanation:** Ids are generated. Omitted status gets `new`; an explicit NULL stays NULL.

### Program 11: UNIQUE violation

```sql
INSERT INTO demo_member (email, age) VALUES ('a@x.com', 40);
```

**Actual error:**

```text
ERROR 1062: Duplicate entry 'a@x.com' for key 'demo_member.email'
```

**Explanation:** The email already exists. (Run the previous program first.)

### Program 12: CHECK violation

```sql
INSERT INTO demo_member (email, age) VALUES ('d@x.com', 12);
```

**Actual error:**

```text
ERROR 3819: Check constraint 'demo_member_chk_1' is violated.
```

**Explanation:** Age 12 breaks `CHECK (age >= 18)`.

### Program 13: NOT NULL violation

```sql
INSERT INTO demo_member (email, age) VALUES (NULL, 20);
```

**Actual error:**

```text
ERROR 1048: Column 'email' cannot be null
```

**Explanation:** `email` is mandatory.

### Program 14: FOREIGN KEY violation

```sql
INSERT INTO employees VALUES (99,'Test','t@x.com',42,NULL,1000,'2025-01-01',NULL);
```

**Actual error:**

```text
ERROR 1452: Cannot add or update a child row: a foreign key constraint fails (`sql_journey`.`employees`, CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`))
```

**Explanation:** Department 42 does not exist, so referential integrity blocks the row.

## 8. Common mistakes

- Thinking `CHECK (age >= 18)` rejects NULL. It does not; add `NOT NULL`.
- Deleting a parent row that still has children.

## 9. Interview questions

**Q. What is referential integrity?**  
Every non-NULL foreign key value must match an existing parent key.

**Q. What do ON DELETE CASCADE and SET NULL do?**  
Delete the child rows, or set their foreign key to NULL, when the parent is deleted.

## 10. Practice problems

1. Create a table demo_book with an auto id, a required title and a price that must be positive, then insert one book.


Solutions: [practice_queries/04_constraints.sql](../practice_queries/04_constraints.sql)
