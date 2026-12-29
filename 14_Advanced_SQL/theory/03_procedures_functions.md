# Stored Procedures and Stored Functions (MySQL)

**Level:** Advanced  |  **Folder:** `14_Advanced_SQL`  |  [Examples](../examples/03_procedures_functions.sql) · [Practice](../practice_queries/03_procedures_functions.sql)

## 1. Introduction and definition

A **procedure** is saved SQL run with `CALL`. A **function** returns one value and is used inside queries.

## 2. Why do we use it?

Reuse logic close to the data.

## 3. Real-world use

Month-end processing, standard calculations.

## 4. Syntax

```sql
DELIMITER $$
CREATE PROCEDURE name(IN p INT, OUT q INT) BEGIN ... END $$
CREATE FUNCTION name(p INT) RETURNS INT DETERMINISTIC RETURN ...; $$
DELIMITER ;
```

## 5. Syntax explained

This is MySQL syntax; PostgreSQL uses PL/pgSQL and SQL Server uses T-SQL. `DELIMITER` is a client command. With binary logging on, creating functions may need admin rights.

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

### Program 09: Procedure with input

```sql
DROP PROCEDURE IF EXISTS get_department_staff;
DELIMITER $$
CREATE PROCEDURE get_department_staff(IN p_dept INT)
BEGIN
    SELECT employee_name, salary FROM employees WHERE department_id = p_dept ORDER BY salary DESC, employee_id;
END $$
DELIMITER ;
CALL get_department_staff(2);
```

**Expected output:**

| employee_name | salary |
|---|---|
| Divya Menon | 72000.00 |
| Kamal Basha | 70000.00 |
| Priya Nair | 65000.00 |

**Explanation:** The parameter filters the result.

### Program 10: Procedure with OUT parameter

```sql
DROP PROCEDURE IF EXISTS count_department_staff;
DELIMITER $$
CREATE PROCEDURE count_department_staff(IN p_dept INT, OUT p_count INT)
BEGIN
    SELECT COUNT(*) INTO p_count FROM employees WHERE department_id = p_dept;
END $$
DELIMITER ;
CALL count_department_staff(1, @n);
SELECT @n AS staff_count;
```

**Expected output:**

| staff_count |
|---|
| 4 |

**Explanation:** The value comes back in a session variable.

### Program 11: Stored function

```sql
DROP FUNCTION IF EXISTS annual_salary;
CREATE FUNCTION annual_salary(monthly DECIMAL(10,2)) RETURNS DECIMAL(12,2) DETERMINISTIC RETURN monthly * 12;
SELECT employee_name, annual_salary(salary) AS yearly FROM employees WHERE department_id=2 ORDER BY employee_id;
```

**Expected output:**

| employee_name | yearly |
|---|---|
| Kamal Basha | 840000.00 |
| Priya Nair | 780000.00 |
| Divya Menon | 864000.00 |

**Explanation:** Used like a built-in function.

### Program 12: Error handling inside a procedure

```sql
DROP PROCEDURE IF EXISTS safe_insert_dept;
DELIMITER $$
CREATE PROCEDURE safe_insert_dept(IN p_id INT, IN p_name VARCHAR(50))
BEGIN
    DECLARE EXIT HANDLER FOR 1062 SELECT 'Duplicate department' AS message;
    INSERT INTO departments VALUES (p_id, p_name, 'Pune');
    SELECT 'Inserted' AS message;
END $$
DELIMITER ;
CALL safe_insert_dept(1,'Engineering');
DROP PROCEDURE safe_insert_dept;
```

**Expected output:**

| message |
|---|
| Duplicate department |

**Explanation:** Error 1062 is caught and turned into a message.

## 8. Common mistakes

- Forgetting to change the delimiter.

## 9. Interview questions

**Q. Procedure vs function?**  
A function returns one value and can be used in SELECT; a procedure is CALLed and can return result sets and OUT values.

## 10. Practice problems

1. Function that returns a tax of 10 percent, apply to 5000.


Solutions: [practice_queries/03_procedures_functions.sql](../practice_queries/03_procedures_functions.sql)
