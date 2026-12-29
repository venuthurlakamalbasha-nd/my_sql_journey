# DCL: GRANT and REVOKE

**Level:** Intermediate  |  **Folder:** `03_SQL_Commands`  |  [Examples](../examples/04_dcl.sql) · [Practice](../practice_queries/04_dcl.sql)

## 1. Introduction and definition

**Data Control Language** gives and removes permissions.

## 2. Why do we use it?

Each user or application should have only the access it needs (least privilege).

## 3. Real-world use

A reporting tool gets read-only access.

## 4. Syntax

```sql
CREATE USER 'name'@'host' IDENTIFIED BY 'password';
GRANT SELECT, INSERT ON db.table TO 'name'@'host';
REVOKE INSERT ON db.table FROM 'name'@'host';
DROP USER 'name'@'host';
```

## 5. Syntax explained

You need an administrative account to run these. The `'user'@'host'` form is MySQL-specific. The password shown is a demo only.

## 6. Sample tables

The examples below create any table they need, so no sample table is required.

## 7. Examples, output and explanation

### Program 12: Create a read-only user

```sql
DROP USER IF EXISTS 'report_demo'@'localhost';
CREATE USER 'report_demo'@'localhost' IDENTIFIED BY 'Demo#Pass2025';
GRANT SELECT ON sql_journey.* TO 'report_demo'@'localhost';
-- unordered
SHOW GRANTS FOR 'report_demo'@'localhost';
```

**Expected output:**

| Grants for report_demo@localhost |
|---|
| GRANT USAGE ON *.* TO `report_demo`@`localhost` |
| GRANT SELECT ON `sql_journey`.* TO `report_demo`@`localhost` |

**Explanation:** `USAGE` means "can log in"; the second line grants read access.

### Program 13: Grant one more privilege

```sql
GRANT INSERT ON sql_journey.orders TO 'report_demo'@'localhost';
-- unordered
SHOW GRANTS FOR 'report_demo'@'localhost';
```

**Expected output:**

| Grants for report_demo@localhost |
|---|
| GRANT USAGE ON *.* TO `report_demo`@`localhost` |
| GRANT SELECT ON `sql_journey`.* TO `report_demo`@`localhost` |
| GRANT INSERT ON `sql_journey`.`orders` TO `report_demo`@`localhost` |

**Explanation:** A table-level privilege is added. (Run the previous program first.)

### Program 14: REVOKE and clean up

```sql
REVOKE INSERT ON sql_journey.orders FROM 'report_demo'@'localhost';
-- unordered
SHOW GRANTS FOR 'report_demo'@'localhost';
DROP USER 'report_demo'@'localhost';
```

**Expected output:**

| Grants for report_demo@localhost |
|---|
| GRANT USAGE ON *.* TO `report_demo`@`localhost` |
| GRANT SELECT ON `sql_journey`.* TO `report_demo`@`localhost` |

**Explanation:** The insert right is removed, then the demo user is dropped.

## 8. Common mistakes

- Giving `ALL PRIVILEGES ON *.*` to an application account.

## 9. Interview questions

**Q. GRANT vs REVOKE?**  
GRANT adds a privilege; REVOKE takes it back.

## 10. Practice problems

1. Show the privileges of your own account.


Solutions: [practice_queries/04_dcl.sql](../practice_queries/04_dcl.sql)
