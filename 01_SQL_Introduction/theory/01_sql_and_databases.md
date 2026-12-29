# SQL, Database, DBMS, RDBMS and MySQL

**Level:** Beginner  |  **Folder:** `01_SQL_Introduction`  |  [Examples](../examples/01_sql_and_databases.sql) · [Practice](../practice_queries/01_sql_and_databases.sql)

## 1. Introduction and definition

- **SQL** (Structured Query Language) is the language used to store, read and change data in relational databases.
- A **database** is an organised collection of data.
- A **DBMS** (Database Management System) is software that manages databases.
- An **RDBMS** is a DBMS that stores data in related tables (MySQL, PostgreSQL, SQL Server, Oracle, SQLite).
- **MySQL** is a popular open-source RDBMS. SQL is the language; MySQL is the software that understands it.

## 2. Why do we use it?

- To store large amounts of data safely and get answers from it quickly.
- Advantages: declarative (you say *what*, not *how*), standardised, scalable, supports security and transactions.

## 3. Real-world use

Banking, e-commerce, hospital records, college portals, HR systems, dashboards, and the data layer behind machine-learning features.

## 4. Syntax

```sql
SHOW DATABASES;
USE database_name;
SHOW TABLES;
SELECT column_list FROM table_name;
```

## 5. Syntax explained

`SHOW` and `USE` are MySQL commands (PostgreSQL uses `\l`, `\c`, `\dt` in psql). `SELECT ... FROM` is standard SQL.

## Key comparisons and diagrams

| SQL | MySQL |
|---|---|
| A query language | A database server (software) |
| Defined by an ISO standard | Made by Oracle, adds its own extensions |
| Used across many products | One of those products |

## 6. Sample tables

Load them first: see [DATABASE_SETUP_GUIDE](../../DATABASE_SETUP_GUIDE.md).

**`departments`**

| department_id | department_name | location |
|---|---|---|
| 1 | Engineering | Bengaluru |
| 2 | Data Analytics | Hyderabad |
| 3 | Sales | Mumbai |
| 4 | Human Resources | Chennai |
| 5 | Legal | Delhi |

## 7. Examples, output and explanation

### Program 01: Check which database you are using

```sql
SELECT DATABASE() AS current_database;
```

**Expected output:**

| current_database |
|---|
| sql_journey |

**Explanation:** `DATABASE()` is a MySQL function returning the selected database.

### Program 02: List the tables

```sql
SHOW TABLES FROM sql_journey LIKE '%s';
```

**Expected output:**

| Tables_in_sql_journey (%s) |
|---|
| courses |
| customers |
| departments |
| employees |
| enrollments |
| order_items |
| orders |
| products |
| students |

**Explanation:** Lists tables whose name ends in `s`. MySQL-specific.

### Program 03: Read a whole table

```sql
SELECT department_id, department_name, location FROM departments ORDER BY department_id;
```

**Expected output:**

| department_id | department_name | location |
|---|---|---|
| 1 | Engineering | Bengaluru |
| 2 | Data Analytics | Hyderabad |
| 3 | Sales | Mumbai |
| 4 | Human Resources | Chennai |
| 5 | Legal | Delhi |

**Explanation:** Returns every row of the chosen columns, ordered by the key.

## 8. Common mistakes

- Calling MySQL "a language". It is software; SQL is the language.
- Forgetting `USE db;` and getting `ERROR 1046: No database selected`.

## 9. Interview questions

**Q. What is the difference between DBMS and RDBMS?**  
An RDBMS stores data in tables linked by keys and enforces integrity; a DBMS is the broader term.

**Q. Is SQL case sensitive?**  
Keywords are not. In MySQL, table-name case sensitivity depends on the operating system; string comparison depends on the collation.

## 10. Practice problems

1. Show all columns of the departments table.

2. Show only department names, alphabetically.

3. Count the departments.


Solutions: [practice_queries/01_sql_and_databases.sql](../practice_queries/01_sql_and_databases.sql)
