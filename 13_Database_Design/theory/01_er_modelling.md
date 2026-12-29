# Database Design and ER Diagrams

**Level:** Intermediate  |  **Folder:** `13_Database_Design`  |  [Examples](../examples/01_er_modelling.sql) · [Practice](../practice_queries/01_er_modelling.sql)

## 1. Introduction and definition

Database design decides which tables and columns exist and how they relate. An **entity** is a thing (Customer), an **attribute** is its property (email), a **relationship** connects entities (Customer places Order).

## 2. Why do we use it?

A good design prevents duplicate and contradictory data.

## 3. Real-world use

Every application; for example a library, a hospital or an online shop.

## 4. Syntax

```sql
1. Collect requirements  2. Find entities  3. List attributes
4. Define relationships  5. Choose keys   6. Normalise  7. Add constraints and indexes
```

## 5. Syntax explained

Draw the ER diagram before writing `CREATE TABLE`.

## Key comparisons and diagrams

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--|{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : "appears in"
```
Attribute kinds: simple, composite (full address), derived (age from birth date), multi-valued (phone numbers, which need their own table).

## 6. Sample tables

The examples below create any table they need, so no sample table is required.

## 7. Examples, output and explanation

### Program 01: Library: entities become tables

```sql
DROP TABLE IF EXISTS demo_loan, demo_lib_book, demo_lib_member;
CREATE TABLE demo_lib_member (member_id INT PRIMARY KEY, name VARCHAR(50) NOT NULL);
CREATE TABLE demo_lib_book (book_id INT PRIMARY KEY, title VARCHAR(100) NOT NULL);
CREATE TABLE demo_loan (loan_id INT PRIMARY KEY, member_id INT NOT NULL, book_id INT NOT NULL, loaned_on DATE NOT NULL, returned_on DATE,
  FOREIGN KEY (member_id) REFERENCES demo_lib_member(member_id), FOREIGN KEY (book_id) REFERENCES demo_lib_book(book_id));
SHOW TABLES LIKE 'demo\_l%';
```

**Expected output:**

| Tables_in_sql_journey (demo\_l%) |
|---|
| demo_lib_book |
| demo_lib_member |
| demo_loan |

**Explanation:** A loan is itself an entity linking members and books.

### Program 02: Use the design

```sql
DELETE FROM demo_loan; DELETE FROM demo_lib_member; DELETE FROM demo_lib_book;
INSERT INTO demo_lib_member VALUES (1,'Asha');
INSERT INTO demo_lib_book VALUES (10,'SQL Basics');
INSERT INTO demo_loan VALUES (100,1,10,'2025-03-01',NULL);
SELECT m.name, b.title, l.loaned_on, l.returned_on FROM demo_loan l JOIN demo_lib_member m USING(member_id) JOIN demo_lib_book b USING(book_id);
```

**Expected output:**

| name | title | loaned_on | returned_on |
|---|---|---|---|
| Asha | SQL Basics | 2025-03-01 | NULL |

**Explanation:** A NULL return date means the book is still out. (Run the previous program first.)

### Program 03: Inspect foreign keys

```sql
SELECT table_name AS child, column_name AS fk_column, referenced_table_name AS parent FROM information_schema.key_column_usage WHERE table_schema='sql_journey' AND referenced_table_name IS NOT NULL AND table_name IN ('orders','order_items','employees') ORDER BY table_name, column_name;
```

**Expected output:**

| child | fk_column | parent |
|---|---|---|
| employees | department_id | departments |
| employees | manager_id | employees |
| order_items | order_id | orders |
| order_items | product_id | products |
| orders | customer_id | customers |

**Explanation:** The data dictionary records every relationship.

## 8. Common mistakes

- Comma-separated values in a column.

## 9. Interview questions

**Q. What is an ER diagram?**  
A picture of entities, attributes and relationships.

## 10. Practice problems

1. List columns of the orders table from information_schema.


Solutions: [practice_queries/01_er_modelling.sql](../practice_queries/01_er_modelling.sql)
