# Classic Problems: Nth Highest Salary and Duplicates

**Level:** Advanced  |  **Folder:** `09_SQL_Subqueries`  |  [Examples](../examples/05_interview_problems.sql) · [Practice](../practice_queries/05_interview_problems.sql)

## 1. Introduction and definition

Frequently asked problems solved with subqueries.

## 2. Why do we use it?

They test NULL handling, ties and grouping.

## 3. Real-world use

Data cleaning and leaderboards.

## 4. Syntax

```sql
SELECT MAX(salary) FROM t WHERE salary < (SELECT MAX(salary) FROM t);
```

## 5. Syntax explained

"Second highest" normally means the second highest **distinct** value.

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

### Program 16: Second-highest salary

```sql
SELECT MAX(salary) AS second_highest FROM employees WHERE salary < (SELECT MAX(salary) FROM employees);
```

**Expected output:**

| second_highest |
|---|
| 90000.00 |

**Explanation:** Returns NULL if there is no second value.

### Program 17: Third-highest salary

```sql
SELECT DISTINCT salary AS third_highest FROM employees ORDER BY salary DESC LIMIT 1 OFFSET 2;
```

**Expected output:**

| third_highest |
|---|
| 85000.00 |

**Explanation:** DISTINCT handles ties.

### Program 18: Nth highest with a correlated subquery

```sql
SELECT DISTINCT salary FROM employees e WHERE 2 = (SELECT COUNT(DISTINCT salary) FROM employees x WHERE x.salary > e.salary);
```

**Expected output:**

| salary |
|---|
| 85000.00 |

**Explanation:** N-1 = 2 higher values means third highest.

### Program 19: Above average salary

```sql
SELECT employee_name, salary FROM employees WHERE salary > (SELECT AVG(salary) FROM employees) ORDER BY salary DESC, employee_id;
```

**Expected output:**

| employee_name | salary |
|---|---|
| Anita Rao | 120000.00 |
| Vikram Singh | 90000.00 |
| Rahul Sharma | 85000.00 |
| Arjun Reddy | 85000.00 |
| Suresh Kumar | 78000.00 |

**Explanation:** Company-wide average.

### Program 20: Find and remove duplicates

```sql
DROP TABLE IF EXISTS demo_contacts;
CREATE TABLE demo_contacts (id INT AUTO_INCREMENT PRIMARY KEY, email VARCHAR(50));
INSERT INTO demo_contacts (email) VALUES ('a@x.com'),('b@x.com'),('a@x.com'),('a@x.com');
SELECT email, COUNT(*) AS copies FROM demo_contacts GROUP BY email HAVING COUNT(*)>1;
DELETE d FROM demo_contacts d JOIN demo_contacts k ON k.email=d.email AND k.id<d.id;
SELECT * FROM demo_contacts ORDER BY id;
DROP TABLE demo_contacts;
```

**Expected output:**

| email | copies |
|---|---|
| a@x.com | 3 |

| id | email |
|---|---|
| 1 | a@x.com |
| 2 | b@x.com |

**Explanation:** Keeps the smallest id of each email (MySQL multi-table DELETE).

## 8. Common mistakes

- `LIMIT 1,1` without DISTINCT returns a tie of the highest.

## 9. Interview questions

**Q. How do you get the Nth highest salary?**  
DENSE_RANK() in a CTE, filtering rank = N.

## 10. Practice problems

1. Second lowest salary.

2. Salaries shared by more than one person, with names.


Solutions: [practice_queries/05_interview_problems.sql](../practice_queries/05_interview_problems.sql)
