# Triggers and Temporary Tables

**Level:** Advanced  |  **Folder:** `14_Advanced_SQL`  |  [Examples](../examples/04_triggers_temp.sql) · [Practice](../practice_queries/04_triggers_temp.sql)

## 1. Introduction and definition

A **trigger** runs automatically before or after INSERT, UPDATE or DELETE. A **temporary table** exists only for your session.

## 2. Why do we use it?

Auditing and rules; holding intermediate results.

## 3. Real-world use

Salary change history.

## 4. Syntax

```sql
CREATE TRIGGER name AFTER UPDATE ON t FOR EACH ROW ...;
CREATE TEMPORARY TABLE tmp AS SELECT ...;
```

## 5. Syntax explained

MySQL triggers are row-level only. `OLD` and `NEW` refer to the row before and after.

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

### Program 13: Audit trigger

```sql
DROP TABLE IF EXISTS demo_salary, demo_audit;
CREATE TABLE demo_salary (id INT PRIMARY KEY, salary INT);
CREATE TABLE demo_audit (id INT, old_salary INT, new_salary INT);
CREATE TRIGGER trg_salary_audit AFTER UPDATE ON demo_salary FOR EACH ROW INSERT INTO demo_audit VALUES (OLD.id, OLD.salary, NEW.salary);
INSERT INTO demo_salary VALUES (1,100),(2,200);
UPDATE demo_salary SET salary = salary + 10;
SELECT * FROM demo_audit ORDER BY id;
```

**Expected output:**

| id | old_salary | new_salary |
|---|---|---|
| 1 | 100 | 110 |
| 2 | 200 | 210 |

**Explanation:** One audit row for each updated row.

### Program 14: Validation trigger

```sql
DROP TRIGGER IF EXISTS trg_no_cut;
DELIMITER $$
CREATE TRIGGER trg_no_cut BEFORE UPDATE ON demo_salary FOR EACH ROW
BEGIN
    IF NEW.salary < OLD.salary THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Salary cannot be reduced';
    END IF;
END $$
DELIMITER ;
SELECT trigger_name, action_timing, event_manipulation FROM information_schema.triggers WHERE event_object_table='demo_salary' ORDER BY trigger_name;
```

**Expected output:**

| TRIGGER_NAME | ACTION_TIMING | EVENT_MANIPULATION |
|---|---|---|
| trg_no_cut | BEFORE | UPDATE |
| trg_salary_audit | AFTER | UPDATE |

**Explanation:** Both triggers on the table are now listed. (Run the previous program first.)

### Program 15: The rule in action

```sql
UPDATE demo_salary SET salary = 1 WHERE id = 1;
```

**Actual error:**

```text
ERROR 1644: Salary cannot be reduced
```

**Explanation:** `SIGNAL` raises a custom error.

### Program 16: Temporary table

```sql
DROP TEMPORARY TABLE IF EXISTS tmp_high;
CREATE TEMPORARY TABLE tmp_high AS SELECT employee_name, salary FROM employees WHERE salary >= 85000;
SELECT * FROM tmp_high ORDER BY salary DESC, employee_name;
DROP TEMPORARY TABLE tmp_high;
DROP TABLE demo_salary, demo_audit;
```

**Expected output:**

| employee_name | salary |
|---|---|
| Anita Rao | 120000.00 |
| Vikram Singh | 90000.00 |
| Arjun Reddy | 85000.00 |
| Rahul Sharma | 85000.00 |

**Explanation:** Gone when dropped or when the session ends; triggers go with their table.

## 8. Common mistakes

- Hidden business logic in many triggers, which is hard to debug.

## 9. Interview questions

**Q. Can a MySQL trigger modify its own table with another statement?**  
No; change `NEW` values in a BEFORE trigger instead.

## 10. Practice problems

1. Temporary table of electronics, count rows.


Solutions: [practice_queries/04_triggers_temp.sql](../practice_queries/04_triggers_temp.sql)
