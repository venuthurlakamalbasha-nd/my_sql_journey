# LEFT JOIN

**Level:** Beginner  |  **Folder:** `08_SQL_Joins`  |  [Examples](../examples/02_left_join.sql) · [Practice](../practice_queries/02_left_join.sql)

## 1. Introduction and definition

Returns all rows of the left table; unmatched right columns are NULL.

## 2. Why do we use it?

To keep rows that have no partner.

## 3. Real-world use

Customers who never ordered.

## 4. Syntax

```sql
SELECT cols FROM a LEFT JOIN b ON a.key = b.key;
```

## 5. Syntax explained

Conditions on the right table belong in `ON` if unmatched left rows must survive.

## Key comparisons and diagrams

```text
 (####(#####)    )     all of A, plus matching B
```
| INNER JOIN | LEFT JOIN |
|---|---|
| matches only | every left row |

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

### Program 04: Every department

```sql
SELECT d.department_name, e.employee_name FROM departments d LEFT JOIN employees e ON e.department_id=d.department_id ORDER BY d.department_id, e.employee_id;
```

**Expected output:**

| department_name | employee_name |
|---|---|
| Engineering | Anita Rao |
| Engineering | Rahul Sharma |
| Engineering | Arjun Reddy |
| Engineering | Suresh Kumar |
| Data Analytics | Kamal Basha |
| Data Analytics | Priya Nair |
| Data Analytics | Divya Menon |
| Sales | Vikram Singh |
| Sales | Sneha Iyer |
| Sales | Farhan Ali |
| Human Resources | Meera Das |
| Legal | NULL |

**Explanation:** Legal appears with NULL.

### Program 05: Anti-join: find unmatched rows

```sql
SELECT c.customer_name FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id WHERE o.order_id IS NULL;
```

**Expected output:**

| customer_name |
|---|
| Imran Khan |

**Explanation:** Customers without orders.

### Program 06: Filter in ON versus WHERE

```sql
SELECT c.customer_name, o.order_id FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id AND o.status='Pending' ORDER BY c.customer_id;
SELECT c.customer_name, o.order_id FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id WHERE o.status='Pending' ORDER BY c.customer_id;
```

**Expected output:**

| customer_name | order_id |
|---|---|
| Asha Traders | NULL |
| Bharat Stores | NULL |
| Chitra Mart | 1012 |
| Deepak Jain | NULL |
| Esha Retail | NULL |
| Ganesh Rao | NULL |
| Harini S | 1010 |
| Imran Khan | NULL |

| customer_name | order_id |
|---|---|
| Chitra Mart | 1012 |
| Harini S | 1010 |

**Explanation:** The first keeps all customers; the second behaves like an inner join.

## 8. Common mistakes

- A `WHERE` condition on the right table that silently removes NULL rows.

## 9. Interview questions

**Q. How do you find rows in A with no match in B?**  
LEFT JOIN plus `WHERE b.key IS NULL`, or NOT EXISTS.

## 10. Practice problems

1. Products never ordered.

2. All students with their number of courses.

3. Departments with no employees.


Solutions: [practice_queries/02_left_join.sql](../practice_queries/02_left_join.sql)
