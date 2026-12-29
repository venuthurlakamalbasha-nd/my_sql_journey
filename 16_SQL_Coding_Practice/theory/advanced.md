# Advanced problems

Load the sample database first ([setup guide](../../DATABASE_SETUP_GUIDE.md)). Full table contents: [table_reference.md](table_reference.md).

## Problem 106: Use a CTE to list departments whose average salary beats the company average.

**Difficulty:** Advanced

**Table structure**

- `employees`(employee_id int PK, employee_name varchar(50), email varchar(80), department_id int, manager_id int, salary decimal(10,2), hire_date date, city varchar(50))

**Sample records** (first 3 rows)

`employees`

| employee_id | employee_name | email | department_id | manager_id | salary | hire_date | city |
|---|---|---|---|---|---|---|---|
| 1 | Anita Rao | anita@example.com | 1 | NULL | 120000.00 | 2019-03-15 | Bengaluru |
| 2 | Rahul Sharma | rahul@example.com | 1 | 1 | 85000.00 | 2021-07-01 | Bengaluru |
| 3 | Kamal Basha | kamal@example.com | 2 | 1 | 70000.00 | 2023-01-10 | Anantapur |

**Query**

```sql
WITH d AS (SELECT department_id, AVG(salary) AS a FROM employees WHERE department_id IS NOT NULL GROUP BY department_id) SELECT department_id, ROUND(a,2) AS average_salary FROM d WHERE a > (SELECT AVG(salary) FROM employees) ORDER BY department_id;
```

**Expected output**

| department_id | average_salary |
|---|---|
| 1 | 92000.00 |

**Step by step**

1. Build department averages.
2. Compare with overall average.

## Problem 107: Show each customer's share of total revenue.

**Difficulty:** Advanced

**Table structure**

- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)
- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
WITH cr AS (SELECT c.customer_id, c.customer_name, SUM(i.quantity*i.unit_price) AS revenue FROM customers c JOIN orders o USING(customer_id) JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY c.customer_id, c.customer_name) SELECT customer_name, revenue, ROUND(100*revenue/SUM(revenue) OVER(),2) AS share_pct FROM cr ORDER BY revenue DESC, customer_name;
```

**Expected output**

| customer_name | revenue | share_pct |
|---|---|---|
| Esha Retail | 117300.00 | 36.76 |
| Asha Traders | 117200.00 | 36.73 |
| Bharat Stores | 40100.00 | 12.57 |
| Ganesh Rao | 39000.00 | 12.22 |
| Chitra Mart | 5500.00 | 1.72 |

**Step by step**

1. Revenue per customer.
2. Divide by window total.

## Problem 108: Find customers above the average customer revenue.

**Difficulty:** Advanced

**Table structure**

- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)
- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
WITH cr AS (SELECT c.customer_id, c.customer_name, SUM(i.quantity*i.unit_price) AS revenue FROM customers c JOIN orders o USING(customer_id) JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY c.customer_id, c.customer_name) SELECT customer_name, revenue FROM cr WHERE revenue > (SELECT AVG(revenue) FROM cr) ORDER BY revenue DESC;
```

**Expected output**

| customer_name | revenue |
|---|---|
| Esha Retail | 117300.00 |
| Asha Traders | 117200.00 |

**Step by step**

1. Revenue CTE.
2. Compare with its average.

## Problem 109: Print the management level of every employee.

**Difficulty:** Advanced

**Table structure**

- `employees`(employee_id int PK, employee_name varchar(50), email varchar(80), department_id int, manager_id int, salary decimal(10,2), hire_date date, city varchar(50))

**Sample records** (first 3 rows)

`employees`

| employee_id | employee_name | email | department_id | manager_id | salary | hire_date | city |
|---|---|---|---|---|---|---|---|
| 1 | Anita Rao | anita@example.com | 1 | NULL | 120000.00 | 2019-03-15 | Bengaluru |
| 2 | Rahul Sharma | rahul@example.com | 1 | 1 | 85000.00 | 2021-07-01 | Bengaluru |
| 3 | Kamal Basha | kamal@example.com | 2 | 1 | 70000.00 | 2023-01-10 | Anantapur |

**Query**

```sql
WITH RECURSIVE t AS (SELECT employee_id, employee_name, 1 AS lvl FROM employees WHERE manager_id IS NULL UNION ALL SELECT e.employee_id, e.employee_name, t.lvl+1 FROM employees e JOIN t ON e.manager_id=t.employee_id) SELECT employee_name, lvl FROM t ORDER BY lvl, employee_id;
```

**Expected output**

| employee_name | lvl |
|---|---|
| Anita Rao | 1 |
| Rahul Sharma | 2 |
| Kamal Basha | 2 |
| Vikram Singh | 2 |
| Meera Das | 2 |
| Neha Gupta | 2 |
| Priya Nair | 3 |
| Sneha Iyer | 3 |
| Arjun Reddy | 3 |
| Farhan Ali | 3 |
| Divya Menon | 3 |
| Suresh Kumar | 3 |

**Step by step**

1. Start at the top.
2. Repeatedly add reports.

## Problem 110: Count direct and indirect reports of employee 1.

**Difficulty:** Advanced

**Table structure**

- `employees`(employee_id int PK, employee_name varchar(50), email varchar(80), department_id int, manager_id int, salary decimal(10,2), hire_date date, city varchar(50))

**Sample records** (first 3 rows)

`employees`

| employee_id | employee_name | email | department_id | manager_id | salary | hire_date | city |
|---|---|---|---|---|---|---|---|
| 1 | Anita Rao | anita@example.com | 1 | NULL | 120000.00 | 2019-03-15 | Bengaluru |
| 2 | Rahul Sharma | rahul@example.com | 1 | 1 | 85000.00 | 2021-07-01 | Bengaluru |
| 3 | Kamal Basha | kamal@example.com | 2 | 1 | 70000.00 | 2023-01-10 | Anantapur |

**Query**

```sql
WITH RECURSIVE t AS (SELECT employee_id FROM employees WHERE manager_id=1 UNION ALL SELECT e.employee_id FROM employees e JOIN t ON e.manager_id=t.employee_id) SELECT COUNT(*) AS total_reports FROM t;
```

**Expected output**

| total_reports |
|---|
| 11 |

**Step by step**

1. Walk the tree.
2. Count rows.

## Problem 111: Generate all months of H1 2025 with delivered revenue.

**Difficulty:** Advanced

**Table structure**

- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
WITH RECURSIVE cal AS (SELECT 1 AS m UNION ALL SELECT m+1 FROM cal WHERE m<6) SELECT cal.m AS month_no, COALESCE(SUM(i.quantity*i.unit_price),0) AS revenue FROM cal LEFT JOIN orders o ON MONTH(o.order_date)=cal.m AND YEAR(o.order_date)=2025 AND o.status='Delivered' LEFT JOIN order_items i ON i.order_id=o.order_id GROUP BY cal.m ORDER BY cal.m;
```

**Expected output**

| month_no | revenue |
|---|---|
| 1 | 86200.00 |
| 2 | 11500.00 |
| 3 | 108000.00 |
| 4 | 49100.00 |
| 5 | 55000.00 |
| 6 | 9300.00 |

**Step by step**

1. Build a month list.
2. Left join sales.
3. Fill zeros.

## Problem 112: Rank employees by salary.

**Difficulty:** Advanced

**Table structure**

- `employees`(employee_id int PK, employee_name varchar(50), email varchar(80), department_id int, manager_id int, salary decimal(10,2), hire_date date, city varchar(50))

**Sample records** (first 3 rows)

`employees`

| employee_id | employee_name | email | department_id | manager_id | salary | hire_date | city |
|---|---|---|---|---|---|---|---|
| 1 | Anita Rao | anita@example.com | 1 | NULL | 120000.00 | 2019-03-15 | Bengaluru |
| 2 | Rahul Sharma | rahul@example.com | 1 | 1 | 85000.00 | 2021-07-01 | Bengaluru |
| 3 | Kamal Basha | kamal@example.com | 2 | 1 | 70000.00 | 2023-01-10 | Anantapur |

**Query**

```sql
SELECT employee_name, salary, DENSE_RANK() OVER(ORDER BY salary DESC) AS salary_rank FROM employees ORDER BY salary_rank, employee_id;
```

**Expected output**

| employee_name | salary | salary_rank |
|---|---|---|
| Anita Rao | 120000.00 | 1 |
| Vikram Singh | 90000.00 | 2 |
| Rahul Sharma | 85000.00 | 3 |
| Arjun Reddy | 85000.00 | 3 |
| Suresh Kumar | 78000.00 | 4 |
| Divya Menon | 72000.00 | 5 |
| Kamal Basha | 70000.00 | 6 |
| Priya Nair | 65000.00 | 7 |
| Meera Das | 60000.00 | 8 |
| Sneha Iyer | 55000.00 | 9 |
| Farhan Ali | 55000.00 | 9 |
| Neha Gupta | 50000.00 | 10 |

**Step by step**

1. Window ranking over all rows.

## Problem 113: Rank employees inside their department.

**Difficulty:** Advanced

**Table structure**

- `employees`(employee_id int PK, employee_name varchar(50), email varchar(80), department_id int, manager_id int, salary decimal(10,2), hire_date date, city varchar(50))

**Sample records** (first 3 rows)

`employees`

| employee_id | employee_name | email | department_id | manager_id | salary | hire_date | city |
|---|---|---|---|---|---|---|---|
| 1 | Anita Rao | anita@example.com | 1 | NULL | 120000.00 | 2019-03-15 | Bengaluru |
| 2 | Rahul Sharma | rahul@example.com | 1 | 1 | 85000.00 | 2021-07-01 | Bengaluru |
| 3 | Kamal Basha | kamal@example.com | 2 | 1 | 70000.00 | 2023-01-10 | Anantapur |

**Query**

```sql
SELECT department_id, employee_name, RANK() OVER(PARTITION BY department_id ORDER BY salary DESC) AS dept_rank FROM employees ORDER BY department_id, dept_rank, employee_id;
```

**Expected output**

| department_id | employee_name | dept_rank |
|---|---|---|
| NULL | Neha Gupta | 1 |
| 1 | Anita Rao | 1 |
| 1 | Rahul Sharma | 2 |
| 1 | Arjun Reddy | 2 |
| 1 | Suresh Kumar | 4 |
| 2 | Divya Menon | 1 |
| 2 | Kamal Basha | 2 |
| 2 | Priya Nair | 3 |
| 3 | Vikram Singh | 1 |
| 3 | Sneha Iyer | 2 |
| 3 | Farhan Ali | 2 |
| 4 | Meera Das | 1 |

**Step by step**

1. Partition by department.
2. Order by salary.

## Problem 114: Find the second-highest salary in each department.

**Difficulty:** Advanced

**Table structure**

- `employees`(employee_id int PK, employee_name varchar(50), email varchar(80), department_id int, manager_id int, salary decimal(10,2), hire_date date, city varchar(50))

**Sample records** (first 3 rows)

`employees`

| employee_id | employee_name | email | department_id | manager_id | salary | hire_date | city |
|---|---|---|---|---|---|---|---|
| 1 | Anita Rao | anita@example.com | 1 | NULL | 120000.00 | 2019-03-15 | Bengaluru |
| 2 | Rahul Sharma | rahul@example.com | 1 | 1 | 85000.00 | 2021-07-01 | Bengaluru |
| 3 | Kamal Basha | kamal@example.com | 2 | 1 | 70000.00 | 2023-01-10 | Anantapur |

**Query**

```sql
WITH r AS (SELECT department_id, employee_name, salary, DENSE_RANK() OVER(PARTITION BY department_id ORDER BY salary DESC) AS k FROM employees WHERE department_id IS NOT NULL) SELECT department_id, employee_name, salary FROM r WHERE k=2 ORDER BY department_id, employee_name;
```

**Expected output**

| department_id | employee_name | salary |
|---|---|---|
| 1 | Arjun Reddy | 85000.00 |
| 1 | Rahul Sharma | 85000.00 |
| 2 | Kamal Basha | 70000.00 |
| 3 | Farhan Ali | 55000.00 |
| 3 | Sneha Iyer | 55000.00 |

**Step by step**

1. Dense rank per department.
2. Keep rank 2.

## Problem 115: Rank customers by delivered revenue.

**Difficulty:** Advanced

**Table structure**

- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)
- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
WITH cr AS (SELECT c.customer_id, c.customer_name, SUM(i.quantity*i.unit_price) AS revenue FROM customers c JOIN orders o USING(customer_id) JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY c.customer_id, c.customer_name) SELECT RANK() OVER(ORDER BY revenue DESC) AS position, customer_name, revenue FROM cr ORDER BY position, customer_name;
```

**Expected output**

| position | customer_name | revenue |
|---|---|---|
| 1 | Esha Retail | 117300.00 |
| 2 | Asha Traders | 117200.00 |
| 3 | Bharat Stores | 40100.00 |
| 4 | Ganesh Rao | 39000.00 |
| 5 | Chitra Mart | 5500.00 |

**Step by step**

1. Aggregate.
2. Then rank.

## Problem 116: Rank products by revenue within category.

**Difficulty:** Advanced

**Table structure**

- `products`(product_id int PK, product_name varchar(60), category varchar(30), price decimal(10,2), stock int)
- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`products`

| product_id | product_name | category | price | stock |
|---|---|---|---|---|
| 101 | Laptop | Electronics | 55000.00 | 15 |
| 102 | Mouse | Electronics | 600.00 | 200 |
| 103 | Keyboard | Electronics | 1200.00 | 120 |

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
WITH pr AS (SELECT p.category, p.product_name, SUM(i.quantity*i.unit_price) AS revenue FROM products p JOIN order_items i USING(product_id) JOIN orders o USING(order_id) WHERE o.status='Delivered' GROUP BY p.product_id, p.category, p.product_name) SELECT category, product_name, revenue, RANK() OVER(PARTITION BY category ORDER BY revenue DESC) AS k FROM pr ORDER BY category, k;
```

**Expected output**

| category | product_name | revenue | k |
|---|---|---|---|
| Electronics | Laptop | 218000.00 | 1 |
| Electronics | Keyboard | 10600.00 | 2 |
| Electronics | Mouse | 8500.00 | 3 |
| Furniture | Office Chair | 52500.00 | 1 |
| Furniture | Desk | 24000.00 | 2 |
| Stationery | Notebook | 4000.00 | 1 |
| Stationery | Pen Pack | 1500.00 | 2 |

**Step by step**

1. Revenue per product.
2. Rank per category.

## Problem 117: Find the top scorer of each course.

**Difficulty:** Advanced

**Table structure**

- `students`(student_id int PK, student_name varchar(50), city varchar(50), age int, admission_date date)
- `courses`(course_id int PK, course_name varchar(50), credits int)
- `enrollments`(enrollment_id int PK, student_id int, course_id int, marks int)

**Sample records** (first 3 rows)

`students`

| student_id | student_name | city | age | admission_date |
|---|---|---|---|---|
| 1 | Aarav | Bengaluru | 21 | 2023-08-01 |
| 2 | Bhavya | Anantapur | 20 | 2023-08-01 |
| 3 | Charan | Hyderabad | 22 | 2022-08-01 |

`courses`

| course_id | course_name | credits |
|---|---|---|
| 1 | SQL Fundamentals | 3 |
| 2 | Python Programming | 4 |
| 3 | Statistics | 3 |

`enrollments`

| enrollment_id | student_id | course_id | marks |
|---|---|---|---|
| 1 | 1 | 1 | 88 |
| 2 | 1 | 2 | 76 |
| 3 | 2 | 1 | 95 |

**Query**

```sql
WITH r AS (SELECT c.course_name, s.student_name, e.marks, RANK() OVER(PARTITION BY e.course_id ORDER BY e.marks DESC) AS k FROM enrollments e JOIN students s USING(student_id) JOIN courses c USING(course_id) WHERE e.marks IS NOT NULL) SELECT course_name, student_name, marks FROM r WHERE k=1 ORDER BY course_name;
```

**Expected output**

| course_name | student_name | marks |
|---|---|---|
| Python Programming | Charan | 91 |
| SQL Fundamentals | Bhavya | 95 |
| Statistics | Bhavya | 82 |

**Step by step**

1. Rank marks per course.
2. Keep first.

## Problem 118: Show the two newest orders of each customer.

**Difficulty:** Advanced

**Table structure**

- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))

**Sample records** (first 3 rows)

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

**Query**

```sql
WITH r AS (SELECT customer_id, order_id, order_date, ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_date DESC, order_id DESC) AS rn FROM orders) SELECT customer_id, order_id, order_date FROM r WHERE rn<=2 ORDER BY customer_id, rn;
```

**Expected output**

| customer_id | order_id | order_date |
|---|---|---|
| 1 | 1009 | 2025-05-09 |
| 1 | 1004 | 2025-02-18 |
| 2 | 1007 | 2025-04-02 |
| 2 | 1002 | 2025-01-25 |
| 3 | 1012 | 2025-06-27 |
| 3 | 1003 | 2025-02-03 |
| 4 | 1005 | 2025-03-07 |
| 5 | 1011 | 2025-06-14 |
| 5 | 1006 | 2025-03-15 |
| 6 | 1008 | 2025-04-22 |
| 7 | 1010 | 2025-05-30 |

**Step by step**

1. Number orders newest first.
2. Keep two.

## Problem 119: Rank students by total marks.

**Difficulty:** Advanced

**Table structure**

- `students`(student_id int PK, student_name varchar(50), city varchar(50), age int, admission_date date)
- `enrollments`(enrollment_id int PK, student_id int, course_id int, marks int)

**Sample records** (first 3 rows)

`students`

| student_id | student_name | city | age | admission_date |
|---|---|---|---|---|
| 1 | Aarav | Bengaluru | 21 | 2023-08-01 |
| 2 | Bhavya | Anantapur | 20 | 2023-08-01 |
| 3 | Charan | Hyderabad | 22 | 2022-08-01 |

`enrollments`

| enrollment_id | student_id | course_id | marks |
|---|---|---|---|
| 1 | 1 | 1 | 88 |
| 2 | 1 | 2 | 76 |
| 3 | 2 | 1 | 95 |

**Query**

```sql
SELECT s.student_name, SUM(e.marks) AS total_marks, DENSE_RANK() OVER(ORDER BY SUM(e.marks) DESC) AS k FROM students s JOIN enrollments e USING(student_id) GROUP BY s.student_id, s.student_name ORDER BY k, s.student_name;
```

**Expected output**

| student_name | total_marks | k |
|---|---|---|
| Charan | 232 | 1 |
| Bhavya | 177 | 2 |
| Deepika | 173 | 3 |
| Aarav | 164 | 4 |
| Fathima | 72 | 5 |
| Eshan | 45 | 6 |

**Step by step**

1. Sum marks.
2. Rank totals.

## Problem 120: Show running delivered revenue by month.

**Difficulty:** Advanced

**Table structure**

- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
WITH m AS (SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS mth, SUM(i.quantity*i.unit_price) AS revenue FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY mth) SELECT mth, revenue, SUM(revenue) OVER(ORDER BY mth) AS running_total FROM m ORDER BY mth;
```

**Expected output**

| mth | revenue | running_total |
|---|---|---|
| 2025-01 | 86200.00 | 86200.00 |
| 2025-02 | 11500.00 | 97700.00 |
| 2025-03 | 108000.00 | 205700.00 |
| 2025-04 | 49100.00 | 254800.00 |
| 2025-05 | 55000.00 | 309800.00 |
| 2025-06 | 9300.00 | 319100.00 |

**Step by step**

1. Monthly totals.
2. Cumulative window.

## Problem 121: Show running payroll by hire date.

**Difficulty:** Advanced

**Table structure**

- `employees`(employee_id int PK, employee_name varchar(50), email varchar(80), department_id int, manager_id int, salary decimal(10,2), hire_date date, city varchar(50))

**Sample records** (first 3 rows)

`employees`

| employee_id | employee_name | email | department_id | manager_id | salary | hire_date | city |
|---|---|---|---|---|---|---|---|
| 1 | Anita Rao | anita@example.com | 1 | NULL | 120000.00 | 2019-03-15 | Bengaluru |
| 2 | Rahul Sharma | rahul@example.com | 1 | 1 | 85000.00 | 2021-07-01 | Bengaluru |
| 3 | Kamal Basha | kamal@example.com | 2 | 1 | 70000.00 | 2023-01-10 | Anantapur |

**Query**

```sql
SELECT employee_name, hire_date, SUM(salary) OVER(ORDER BY hire_date, employee_id) AS running_payroll FROM employees ORDER BY hire_date, employee_id;
```

**Expected output**

| employee_name | hire_date | running_payroll |
|---|---|---|
| Anita Rao | 2019-03-15 | 120000.00 |
| Vikram Singh | 2020-05-25 | 210000.00 |
| Rahul Sharma | 2021-07-01 | 295000.00 |
| Meera Das | 2021-09-30 | 355000.00 |
| Arjun Reddy | 2022-02-14 | 440000.00 |
| Priya Nair | 2022-11-20 | 505000.00 |
| Kamal Basha | 2023-01-10 | 575000.00 |
| Sneha Iyer | 2023-06-05 | 630000.00 |
| Suresh Kumar | 2023-08-21 | 708000.00 |
| Farhan Ali | 2024-01-08 | 763000.00 |
| Divya Menon | 2024-03-18 | 835000.00 |
| Neha Gupta | 2024-07-01 | 885000.00 |

**Step by step**

1. Order by hire date.
2. Accumulate.

## Problem 122: Show running order count per customer.

**Difficulty:** Advanced

**Table structure**

- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))

**Sample records** (first 3 rows)

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

**Query**

```sql
SELECT customer_id, order_date, COUNT(*) OVER(PARTITION BY customer_id ORDER BY order_date, order_id) AS order_number FROM orders ORDER BY customer_id, order_date;
```

**Expected output**

| customer_id | order_date | order_number |
|---|---|---|
| 1 | 2025-01-12 | 1 |
| 1 | 2025-02-18 | 2 |
| 1 | 2025-05-09 | 3 |
| 2 | 2025-01-25 | 1 |
| 2 | 2025-04-02 | 2 |
| 3 | 2025-02-03 | 1 |
| 3 | 2025-06-27 | 2 |
| 4 | 2025-03-07 | 1 |
| 5 | 2025-03-15 | 1 |
| 5 | 2025-06-14 | 2 |
| 6 | 2025-04-22 | 1 |
| 7 | 2025-05-30 | 1 |

**Step by step**

1. Partition by customer.
2. Cumulative count.

## Problem 123: Show cumulative units sold per product over time.

**Difficulty:** Advanced

**Table structure**

- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
SELECT i.product_id, o.order_date, SUM(i.quantity) OVER(PARTITION BY i.product_id ORDER BY o.order_date, o.order_id) AS cumulative_units FROM order_items i JOIN orders o USING(order_id) ORDER BY i.product_id, o.order_date;
```

**Expected output**

| product_id | order_date | cumulative_units |
|---|---|---|
| 101 | 2025-01-12 | 1 |
| 101 | 2025-03-15 | 3 |
| 101 | 2025-05-09 | 4 |
| 102 | 2025-01-12 | 2 |
| 102 | 2025-04-02 | 12 |
| 102 | 2025-06-14 | 15 |
| 103 | 2025-02-18 | 5 |
| 103 | 2025-04-02 | 9 |
| 104 | 2025-01-25 | 4 |
| 104 | 2025-04-22 | 6 |
| 104 | 2025-06-14 | 7 |
| 105 | 2025-03-07 | 1 |
| 105 | 2025-04-22 | 3 |
| 106 | 2025-02-03 | 50 |
| 106 | 2025-05-30 | 150 |
| 107 | 2025-02-03 | 10 |
| 107 | 2025-06-27 | 30 |

**Step by step**

1. Partition by product.
2. Accumulate quantity.

## Problem 124: Calculate month-over-month revenue growth.

**Difficulty:** Advanced

**Table structure**

- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
WITH m AS (SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS mth, SUM(i.quantity*i.unit_price) AS revenue FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY mth) SELECT mth, revenue, ROUND(100*(revenue-LAG(revenue) OVER(ORDER BY mth))/NULLIF(LAG(revenue) OVER(ORDER BY mth),0),2) AS growth_pct FROM m ORDER BY mth;
```

**Expected output**

| mth | revenue | growth_pct |
|---|---|---|
| 2025-01 | 86200.00 | NULL |
| 2025-02 | 11500.00 | -86.66 |
| 2025-03 | 108000.00 | 839.13 |
| 2025-04 | 49100.00 | -54.54 |
| 2025-05 | 55000.00 | 12.02 |
| 2025-06 | 9300.00 | -83.09 |

**Step by step**

1. Monthly totals.
2. Previous month with LAG.
3. Percentage.

## Problem 125: Calculate a 3-month moving average of revenue.

**Difficulty:** Advanced

**Table structure**

- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
WITH m AS (SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS mth, SUM(i.quantity*i.unit_price) AS revenue FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY mth) SELECT mth, ROUND(AVG(revenue) OVER(ORDER BY mth ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2) AS moving_average FROM m ORDER BY mth;
```

**Expected output**

| mth | moving_average |
|---|---|
| 2025-01 | 86200.00 |
| 2025-02 | 48850.00 |
| 2025-03 | 68566.67 |
| 2025-04 | 56200.00 |
| 2025-05 | 70700.00 |
| 2025-06 | 37800.00 |

**Step by step**

1. Monthly totals.
2. Frame of three rows.

## Problem 126: Show days since each customer's previous order.

**Difficulty:** Advanced

**Table structure**

- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))

**Sample records** (first 3 rows)

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

**Query**

```sql
SELECT customer_id, order_date, DATEDIFF(order_date, LAG(order_date) OVER(PARTITION BY customer_id ORDER BY order_date)) AS days_since_previous FROM orders ORDER BY customer_id, order_date;
```

**Expected output**

| customer_id | order_date | days_since_previous |
|---|---|---|
| 1 | 2025-01-12 | NULL |
| 1 | 2025-02-18 | 37 |
| 1 | 2025-05-09 | 80 |
| 2 | 2025-01-25 | NULL |
| 2 | 2025-04-02 | 67 |
| 3 | 2025-02-03 | NULL |
| 3 | 2025-06-27 | 144 |
| 4 | 2025-03-07 | NULL |
| 5 | 2025-03-15 | NULL |
| 5 | 2025-06-14 | 91 |
| 6 | 2025-04-22 | NULL |
| 7 | 2025-05-30 | NULL |

**Step by step**

1. LAG inside customer.
2. Date difference.

## Problem 127: Find employees earning above their department average.

**Difficulty:** Advanced

**Table structure**

- `employees`(employee_id int PK, employee_name varchar(50), email varchar(80), department_id int, manager_id int, salary decimal(10,2), hire_date date, city varchar(50))

**Sample records** (first 3 rows)

`employees`

| employee_id | employee_name | email | department_id | manager_id | salary | hire_date | city |
|---|---|---|---|---|---|---|---|
| 1 | Anita Rao | anita@example.com | 1 | NULL | 120000.00 | 2019-03-15 | Bengaluru |
| 2 | Rahul Sharma | rahul@example.com | 1 | 1 | 85000.00 | 2021-07-01 | Bengaluru |
| 3 | Kamal Basha | kamal@example.com | 2 | 1 | 70000.00 | 2023-01-10 | Anantapur |

**Query**

```sql
SELECT employee_name, department_id, salary FROM employees e WHERE salary > (SELECT AVG(salary) FROM employees x WHERE x.department_id=e.department_id) ORDER BY department_id, employee_id;
```

**Expected output**

| employee_name | department_id | salary |
|---|---|---|
| Anita Rao | 1 | 120000.00 |
| Kamal Basha | 2 | 70000.00 |
| Divya Menon | 2 | 72000.00 |
| Vikram Singh | 3 | 90000.00 |

**Step by step**

1. For each row compute its department average.

**Alternative solution**

```sql
WITH a AS (SELECT employee_name, employee_id, department_id, salary, AVG(salary) OVER(PARTITION BY department_id) AS av FROM employees WHERE department_id IS NOT NULL) SELECT employee_name, department_id, salary FROM a WHERE salary>av ORDER BY department_id, employee_id;
```

## Problem 128: Find the highest earner of each department.

**Difficulty:** Advanced

**Table structure**

- `employees`(employee_id int PK, employee_name varchar(50), email varchar(80), department_id int, manager_id int, salary decimal(10,2), hire_date date, city varchar(50))

**Sample records** (first 3 rows)

`employees`

| employee_id | employee_name | email | department_id | manager_id | salary | hire_date | city |
|---|---|---|---|---|---|---|---|
| 1 | Anita Rao | anita@example.com | 1 | NULL | 120000.00 | 2019-03-15 | Bengaluru |
| 2 | Rahul Sharma | rahul@example.com | 1 | 1 | 85000.00 | 2021-07-01 | Bengaluru |
| 3 | Kamal Basha | kamal@example.com | 2 | 1 | 70000.00 | 2023-01-10 | Anantapur |

**Query**

```sql
SELECT employee_name, department_id, salary FROM employees e WHERE salary = (SELECT MAX(salary) FROM employees x WHERE x.department_id=e.department_id) ORDER BY department_id;
```

**Expected output**

| employee_name | department_id | salary |
|---|---|---|
| Anita Rao | 1 | 120000.00 |
| Divya Menon | 2 | 72000.00 |
| Vikram Singh | 3 | 90000.00 |
| Meera Das | 4 | 60000.00 |

**Step by step**

1. Correlated maximum per department.

## Problem 129: Find customers whose latest order is delivered.

**Difficulty:** Advanced

**Table structure**

- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)
- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))

**Sample records** (first 3 rows)

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

**Query**

```sql
SELECT c.customer_name FROM customers c JOIN orders o USING(customer_id) WHERE o.order_date=(SELECT MAX(x.order_date) FROM orders x WHERE x.customer_id=c.customer_id) AND o.status='Delivered' ORDER BY c.customer_id;
```

**Expected output**

| customer_name |
|---|
| Asha Traders |
| Bharat Stores |
| Esha Retail |
| Ganesh Rao |

**Step by step**

1. Find each latest order.
2. Test status.

## Problem 130: Find products priced above their category average.

**Difficulty:** Advanced

**Table structure**

- `products`(product_id int PK, product_name varchar(60), category varchar(30), price decimal(10,2), stock int)

**Sample records** (first 3 rows)

`products`

| product_id | product_name | category | price | stock |
|---|---|---|---|---|
| 101 | Laptop | Electronics | 55000.00 | 15 |
| 102 | Mouse | Electronics | 600.00 | 200 |
| 103 | Keyboard | Electronics | 1200.00 | 120 |

**Query**

```sql
SELECT product_name, category, price FROM products p WHERE price>(SELECT AVG(price) FROM products q WHERE q.category=p.category) ORDER BY category, price;
```

**Expected output**

| product_name | category | price |
|---|---|---|
| Laptop | Electronics | 55000.00 |
| Desk | Furniture | 12000.00 |
| Pen Pack | Stationery | 150.00 |

**Step by step**

1. Correlate on category.

## Problem 131: Find students who beat the course average.

**Difficulty:** Advanced

**Table structure**

- `enrollments`(enrollment_id int PK, student_id int, course_id int, marks int)

**Sample records** (first 3 rows)

`enrollments`

| enrollment_id | student_id | course_id | marks |
|---|---|---|---|
| 1 | 1 | 1 | 88 |
| 2 | 1 | 2 | 76 |
| 3 | 2 | 1 | 95 |

**Query**

```sql
SELECT e.course_id, e.student_id, e.marks FROM enrollments e WHERE e.marks>(SELECT AVG(x.marks) FROM enrollments x WHERE x.course_id=e.course_id) ORDER BY e.course_id, e.student_id;
```

**Expected output**

| course_id | student_id | marks |
|---|---|---|
| 1 | 1 | 88 |
| 1 | 2 | 95 |
| 1 | 4 | 88 |
| 2 | 3 | 91 |
| 2 | 4 | 85 |
| 3 | 2 | 82 |
| 3 | 3 | 74 |

**Step by step**

1. Average per course.
2. Compare.

## Problem 132: Find students enrolled in both course 1 and course 2.

**Difficulty:** Advanced

**Table structure**

- `students`(student_id int PK, student_name varchar(50), city varchar(50), age int, admission_date date)
- `enrollments`(enrollment_id int PK, student_id int, course_id int, marks int)

**Sample records** (first 3 rows)

`students`

| student_id | student_name | city | age | admission_date |
|---|---|---|---|---|
| 1 | Aarav | Bengaluru | 21 | 2023-08-01 |
| 2 | Bhavya | Anantapur | 20 | 2023-08-01 |
| 3 | Charan | Hyderabad | 22 | 2022-08-01 |

`enrollments`

| enrollment_id | student_id | course_id | marks |
|---|---|---|---|
| 1 | 1 | 1 | 88 |
| 2 | 1 | 2 | 76 |
| 3 | 2 | 1 | 95 |

**Query**

```sql
SELECT s.student_name FROM students s WHERE EXISTS (SELECT 1 FROM enrollments e WHERE e.student_id=s.student_id AND e.course_id=1) AND EXISTS (SELECT 1 FROM enrollments e WHERE e.student_id=s.student_id AND e.course_id=2) ORDER BY s.student_id;
```

**Expected output**

| student_name |
|---|
| Aarav |
| Charan |
| Deepika |

**Step by step**

1. Two existence tests.

**Alternative solution**

```sql
SELECT s.student_name FROM students s JOIN enrollments e USING(student_id) WHERE e.course_id IN (1,2) GROUP BY s.student_id, s.student_name HAVING COUNT(*)=2 ORDER BY s.student_id;
```

## Problem 133: Find customers who bought every category that customer 1 bought.

**Difficulty:** Advanced

**Table structure**

- `products`(product_id int PK, product_name varchar(60), category varchar(30), price decimal(10,2), stock int)
- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`products`

| product_id | product_name | category | price | stock |
|---|---|---|---|---|
| 101 | Laptop | Electronics | 55000.00 | 15 |
| 102 | Mouse | Electronics | 600.00 | 200 |
| 103 | Keyboard | Electronics | 1200.00 | 120 |

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
WITH b AS (SELECT DISTINCT o.customer_id, p.category FROM orders o JOIN order_items i USING(order_id) JOIN products p USING(product_id)) SELECT customer_id FROM b WHERE category IN (SELECT category FROM b WHERE customer_id=1) AND customer_id<>1 GROUP BY customer_id HAVING COUNT(*)=(SELECT COUNT(*) FROM b WHERE customer_id=1) ORDER BY customer_id;
```

**Expected output**

| customer_id |
|---|
| 2 |
| 5 |

**Step by step**

1. List categories per customer.
2. Count matches with customer 1.

## Problem 134: Show full order details across four tables.

**Difficulty:** Advanced

**Table structure**

- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)
- `products`(product_id int PK, product_name varchar(60), category varchar(30), price decimal(10,2), stock int)
- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

`products`

| product_id | product_name | category | price | stock |
|---|---|---|---|---|
| 101 | Laptop | Electronics | 55000.00 | 15 |
| 102 | Mouse | Electronics | 600.00 | 200 |
| 103 | Keyboard | Electronics | 1200.00 | 120 |

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
SELECT o.order_id, c.customer_name, p.product_name, i.quantity*i.unit_price AS amount FROM orders o JOIN customers c USING(customer_id) JOIN order_items i USING(order_id) JOIN products p USING(product_id) ORDER BY o.order_id, p.product_name;
```

**Expected output**

| order_id | customer_name | product_name | amount |
|---|---|---|---|
| 1001 | Asha Traders | Laptop | 55000.00 |
| 1001 | Asha Traders | Mouse | 1200.00 |
| 1002 | Bharat Stores | Office Chair | 30000.00 |
| 1003 | Chitra Mart | Notebook | 4000.00 |
| 1003 | Chitra Mart | Pen Pack | 1500.00 |
| 1004 | Asha Traders | Keyboard | 6000.00 |
| 1005 | Deepak Jain | Desk | 12000.00 |
| 1006 | Esha Retail | Laptop | 108000.00 |
| 1007 | Bharat Stores | Keyboard | 4600.00 |
| 1007 | Bharat Stores | Mouse | 5500.00 |
| 1008 | Ganesh Rao | Desk | 24000.00 |
| 1008 | Ganesh Rao | Office Chair | 15000.00 |
| 1009 | Asha Traders | Laptop | 55000.00 |
| 1010 | Harini S | Notebook | 7500.00 |
| 1011 | Esha Retail | Mouse | 1800.00 |
| 1011 | Esha Retail | Office Chair | 7500.00 |
| 1012 | Chitra Mart | Pen Pack | 2800.00 |

**Step by step**

1. Chain three joins.
2. Compute line amount.

## Problem 135: Find pairs of products bought together.

**Difficulty:** Advanced

**Table structure**

- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
SELECT a.product_id AS product_a, b.product_id AS product_b, COUNT(*) AS times FROM order_items a JOIN order_items b ON a.order_id=b.order_id AND a.product_id<b.product_id GROUP BY a.product_id, b.product_id ORDER BY times DESC, product_a, product_b;
```

**Expected output**

| product_a | product_b | times |
|---|---|---|
| 101 | 102 | 1 |
| 102 | 103 | 1 |
| 102 | 104 | 1 |
| 104 | 105 | 1 |
| 106 | 107 | 1 |

**Step by step**

1. Self join items by order.
2. Count pairs.

## Problem 136: Show every department with its top earner, even if empty.

**Difficulty:** Advanced

**Table structure**

- `departments`(department_id int PK, department_name varchar(50), location varchar(50))
- `employees`(employee_id int PK, employee_name varchar(50), email varchar(80), department_id int, manager_id int, salary decimal(10,2), hire_date date, city varchar(50))

**Sample records** (first 3 rows)

`departments`

| department_id | department_name | location |
|---|---|---|
| 1 | Engineering | Bengaluru |
| 2 | Data Analytics | Hyderabad |
| 3 | Sales | Mumbai |

`employees`

| employee_id | employee_name | email | department_id | manager_id | salary | hire_date | city |
|---|---|---|---|---|---|---|---|
| 1 | Anita Rao | anita@example.com | 1 | NULL | 120000.00 | 2019-03-15 | Bengaluru |
| 2 | Rahul Sharma | rahul@example.com | 1 | 1 | 85000.00 | 2021-07-01 | Bengaluru |
| 3 | Kamal Basha | kamal@example.com | 2 | 1 | 70000.00 | 2023-01-10 | Anantapur |

**Query**

```sql
WITH r AS (SELECT department_id, employee_name, salary, ROW_NUMBER() OVER(PARTITION BY department_id ORDER BY salary DESC, employee_id) AS rn FROM employees) SELECT d.department_name, r.employee_name, r.salary FROM departments d LEFT JOIN r ON r.department_id=d.department_id AND r.rn=1 ORDER BY d.department_id;
```

**Expected output**

| department_name | employee_name | salary |
|---|---|---|
| Engineering | Anita Rao | 120000.00 |
| Data Analytics | Divya Menon | 72000.00 |
| Sales | Vikram Singh | 90000.00 |
| Human Resources | Meera Das | 60000.00 |
| Legal | NULL | NULL |

**Step by step**

1. Rank per department.
2. Left join rank 1.

## Problem 137: Make a student by course matrix of marks.

**Difficulty:** Advanced

**Table structure**

- `students`(student_id int PK, student_name varchar(50), city varchar(50), age int, admission_date date)
- `enrollments`(enrollment_id int PK, student_id int, course_id int, marks int)

**Sample records** (first 3 rows)

`students`

| student_id | student_name | city | age | admission_date |
|---|---|---|---|---|
| 1 | Aarav | Bengaluru | 21 | 2023-08-01 |
| 2 | Bhavya | Anantapur | 20 | 2023-08-01 |
| 3 | Charan | Hyderabad | 22 | 2022-08-01 |

`enrollments`

| enrollment_id | student_id | course_id | marks |
|---|---|---|---|
| 1 | 1 | 1 | 88 |
| 2 | 1 | 2 | 76 |
| 3 | 2 | 1 | 95 |

**Query**

```sql
SELECT s.student_name, MAX(CASE WHEN e.course_id=1 THEN e.marks END) AS sql_marks, MAX(CASE WHEN e.course_id=2 THEN e.marks END) AS python_marks, MAX(CASE WHEN e.course_id=3 THEN e.marks END) AS statistics_marks FROM students s LEFT JOIN enrollments e USING(student_id) GROUP BY s.student_id, s.student_name ORDER BY s.student_id;
```

**Expected output**

| student_name | sql_marks | python_marks | statistics_marks |
|---|---|---|---|
| Aarav | 88 | 76 | NULL |
| Bhavya | 95 | NULL | 82 |
| Charan | 67 | 91 | 74 |
| Deepika | 88 | 85 | NULL |
| Eshan | NULL | NULL | 45 |
| Fathima | 72 | NULL | NULL |
| Gokul | NULL | NULL | NULL |

**Step by step**

1. Join.
2. Group by student.
3. One CASE per course.

## Problem 138: Reconcile departments and employees from both sides.

**Difficulty:** Advanced

**Table structure**

- `departments`(department_id int PK, department_name varchar(50), location varchar(50))
- `employees`(employee_id int PK, employee_name varchar(50), email varchar(80), department_id int, manager_id int, salary decimal(10,2), hire_date date, city varchar(50))

**Sample records** (first 3 rows)

`departments`

| department_id | department_name | location |
|---|---|---|
| 1 | Engineering | Bengaluru |
| 2 | Data Analytics | Hyderabad |
| 3 | Sales | Mumbai |

`employees`

| employee_id | employee_name | email | department_id | manager_id | salary | hire_date | city |
|---|---|---|---|---|---|---|---|
| 1 | Anita Rao | anita@example.com | 1 | NULL | 120000.00 | 2019-03-15 | Bengaluru |
| 2 | Rahul Sharma | rahul@example.com | 1 | 1 | 85000.00 | 2021-07-01 | Bengaluru |
| 3 | Kamal Basha | kamal@example.com | 2 | 1 | 70000.00 | 2023-01-10 | Anantapur |

**Query**

```sql
SELECT d.department_name, e.employee_name FROM departments d LEFT JOIN employees e USING(department_id) WHERE e.employee_id IS NULL UNION ALL SELECT NULL, e.employee_name FROM employees e WHERE e.department_id IS NULL ORDER BY department_name, employee_name;
```

**Expected output**

| department_name | employee_name |
|---|---|
| NULL | Neha Gupta |
| Legal | NULL |

**Step by step**

1. Find empty departments.
2. Add unassigned employees.

## Problem 139: Business: find repeat customers.

**Difficulty:** Advanced

**Table structure**

- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)
- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))

**Sample records** (first 3 rows)

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

**Query**

```sql
SELECT c.customer_name, COUNT(*) AS delivered_orders FROM customers c JOIN orders o USING(customer_id) WHERE o.status='Delivered' GROUP BY c.customer_id, c.customer_name HAVING COUNT(*)>1 ORDER BY delivered_orders DESC, c.customer_name;
```

**Expected output**

| customer_name | delivered_orders |
|---|---|
| Asha Traders | 3 |
| Bharat Stores | 2 |
| Esha Retail | 2 |

**Step by step**

1. Count delivered orders.
2. Keep more than one.

## Problem 140: Business: find customers inactive since April 2025.

**Difficulty:** Advanced

**Table structure**

- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)
- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))

**Sample records** (first 3 rows)

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

**Query**

```sql
SELECT c.customer_name, MAX(o.order_date) AS last_order FROM customers c LEFT JOIN orders o USING(customer_id) GROUP BY c.customer_id, c.customer_name HAVING last_order IS NULL OR last_order < '2025-04-01' ORDER BY c.customer_id;
```

**Expected output**

| customer_name | last_order |
|---|---|
| Deepak Jain | 2025-03-07 |
| Imran Khan | NULL |

**Step by step**

1. Latest order per customer.
2. Keep old or missing.

## Problem 141: Business: revenue lost to cancelled orders.

**Difficulty:** Advanced

**Table structure**

- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
SELECT COALESCE(SUM(i.quantity*i.unit_price),0) AS lost_revenue FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Cancelled';
```

**Expected output**

| lost_revenue |
|---|
| 12000.00 |

**Step by step**

1. Filter cancelled.
2. Sum.

## Problem 142: Business: average order value per month.

**Difficulty:** Advanced

**Table structure**

- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
WITH t AS (SELECT o.order_id, DATE_FORMAT(o.order_date,'%Y-%m') AS mth, SUM(i.quantity*i.unit_price) AS total FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY o.order_id, mth) SELECT mth, ROUND(AVG(total),2) AS average_order_value FROM t GROUP BY mth ORDER BY mth;
```

**Expected output**

| mth | average_order_value |
|---|---|
| 2025-01 | 43100.00 |
| 2025-02 | 5750.00 |
| 2025-03 | 108000.00 |
| 2025-04 | 24550.00 |
| 2025-05 | 55000.00 |
| 2025-06 | 9300.00 |

**Step by step**

1. Total each order.
2. Average by month.

## Problem 143: Business: categories contributing at least 10 percent of revenue.

**Difficulty:** Advanced

**Table structure**

- `products`(product_id int PK, product_name varchar(60), category varchar(30), price decimal(10,2), stock int)
- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`products`

| product_id | product_name | category | price | stock |
|---|---|---|---|---|
| 101 | Laptop | Electronics | 55000.00 | 15 |
| 102 | Mouse | Electronics | 600.00 | 200 |
| 103 | Keyboard | Electronics | 1200.00 | 120 |

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
WITH c AS (SELECT p.category, SUM(i.quantity*i.unit_price) AS revenue FROM products p JOIN order_items i USING(product_id) JOIN orders o USING(order_id) WHERE o.status='Delivered' GROUP BY p.category), s AS (SELECT category, ROUND(100*revenue/SUM(revenue) OVER(),2) AS pct FROM c) SELECT category, pct FROM s WHERE pct>=10 ORDER BY pct DESC;
```

**Expected output**

| category | pct |
|---|---|
| Electronics | 74.30 |
| Furniture | 23.97 |

**Step by step**

1. Revenue by category.
2. Window share.
3. Filter.

## Problem 144: Business: products that need restocking.

**Difficulty:** Advanced

**Table structure**

- `products`(product_id int PK, product_name varchar(60), category varchar(30), price decimal(10,2), stock int)
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`products`

| product_id | product_name | category | price | stock |
|---|---|---|---|---|
| 101 | Laptop | Electronics | 55000.00 | 15 |
| 102 | Mouse | Electronics | 600.00 | 200 |
| 103 | Keyboard | Electronics | 1200.00 | 120 |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
SELECT p.product_name, p.stock, COALESCE(SUM(i.quantity),0) AS units_ordered FROM products p LEFT JOIN order_items i USING(product_id) GROUP BY p.product_id, p.product_name, p.stock HAVING p.stock < units_ordered ORDER BY p.product_name;
```

**Expected output**

| product_name | stock | units_ordered |
|---|---|---|
| Pen Pack | 0 | 30 |

**Step by step**

1. Sum demand.
2. Compare with stock.

## Problem 145: Business: split customers into revenue tiers.

**Difficulty:** Advanced

**Table structure**

- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)
- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
WITH cr AS (SELECT c.customer_id, c.customer_name, SUM(i.quantity*i.unit_price) AS revenue FROM customers c JOIN orders o USING(customer_id) JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY c.customer_id, c.customer_name) SELECT customer_name, revenue, NTILE(3) OVER(ORDER BY revenue DESC) AS tier FROM cr ORDER BY tier, revenue DESC;
```

**Expected output**

| customer_name | revenue | tier |
|---|---|---|
| Esha Retail | 117300.00 | 1 |
| Asha Traders | 117200.00 | 1 |
| Bharat Stores | 40100.00 | 2 |
| Ganesh Rao | 39000.00 | 2 |
| Chitra Mart | 5500.00 | 3 |

**Step by step**

1. Revenue per customer.
2. Three buckets.

## Problem 146: Optimise: filter a month without applying a function to the column.

**Difficulty:** Advanced

**Table structure**

- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))

**Sample records** (first 3 rows)

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

**Query**

```sql
SELECT order_id, order_date FROM orders WHERE order_date>='2025-02-01' AND order_date<'2025-03-01' ORDER BY order_id;
```

**Expected output**

| order_id | order_date |
|---|---|
| 1003 | 2025-02-03 |
| 1004 | 2025-02-18 |

**Step by step**

1. Use a range so an index on the date can be used.

**Alternative solution**

```sql
SELECT order_id, order_date FROM orders WHERE MONTH(order_date)=2 AND YEAR(order_date)=2025 ORDER BY order_id;
```

## Problem 147: Optimise: replace COUNT with EXISTS to test for orders.

**Difficulty:** Advanced

**Table structure**

- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)
- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))

**Sample records** (first 3 rows)

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

**Query**

```sql
SELECT c.customer_name FROM customers c WHERE EXISTS (SELECT 1 FROM orders o WHERE o.customer_id=c.customer_id) ORDER BY c.customer_id;
```

**Expected output**

| customer_name |
|---|
| Asha Traders |
| Bharat Stores |
| Chitra Mart |
| Deepak Jain |
| Esha Retail |
| Ganesh Rao |
| Harini S |

**Step by step**

1. EXISTS can stop at the first match.

**Alternative solution**

```sql
SELECT c.customer_name FROM customers c WHERE (SELECT COUNT(*) FROM orders o WHERE o.customer_id=c.customer_id)>0 ORDER BY c.customer_id;
```

## Problem 148: Optimise: keyset pagination for the next 3 orders after id 1005.

**Difficulty:** Advanced

**Table structure**

- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))

**Sample records** (first 3 rows)

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

**Query**

```sql
SELECT order_id, order_date FROM orders WHERE order_id>1005 ORDER BY order_id LIMIT 3;
```

**Expected output**

| order_id | order_date |
|---|---|
| 1006 | 2025-03-15 |
| 1007 | 2025-04-02 |
| 1008 | 2025-04-22 |

**Step by step**

1. Seek by key instead of OFFSET.

**Alternative solution**

```sql
SELECT order_id, order_date FROM orders ORDER BY order_id LIMIT 3 OFFSET 5;
```

## Problem 149: Optimise: aggregate before joining.

**Difficulty:** Advanced

**Table structure**

- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
WITH t AS (SELECT order_id, SUM(quantity*unit_price) AS total FROM order_items GROUP BY order_id) SELECT o.order_id, o.status, t.total FROM orders o JOIN t USING(order_id) ORDER BY o.order_id;
```

**Expected output**

| order_id | status | total |
|---|---|---|
| 1001 | Delivered | 56200.00 |
| 1002 | Delivered | 30000.00 |
| 1003 | Delivered | 5500.00 |
| 1004 | Delivered | 6000.00 |
| 1005 | Cancelled | 12000.00 |
| 1006 | Delivered | 108000.00 |
| 1007 | Delivered | 10100.00 |
| 1008 | Delivered | 39000.00 |
| 1009 | Delivered | 55000.00 |
| 1010 | Pending | 7500.00 |
| 1011 | Delivered | 9300.00 |
| 1012 | Pending | 2800.00 |

**Step by step**

1. Reduce item rows first.
2. Then join one-to-one.

## Problem 150: Optimise: use one pass for several counts.

**Difficulty:** Advanced

**Table structure**

- `employees`(employee_id int PK, employee_name varchar(50), email varchar(80), department_id int, manager_id int, salary decimal(10,2), hire_date date, city varchar(50))

**Sample records** (first 3 rows)

`employees`

| employee_id | employee_name | email | department_id | manager_id | salary | hire_date | city |
|---|---|---|---|---|---|---|---|
| 1 | Anita Rao | anita@example.com | 1 | NULL | 120000.00 | 2019-03-15 | Bengaluru |
| 2 | Rahul Sharma | rahul@example.com | 1 | 1 | 85000.00 | 2021-07-01 | Bengaluru |
| 3 | Kamal Basha | kamal@example.com | 2 | 1 | 70000.00 | 2023-01-10 | Anantapur |

**Query**

```sql
SELECT COUNT(*) AS all_employees, SUM(salary>=80000) AS high_earners, SUM(city='Bengaluru') AS in_bengaluru FROM employees;
```

**Expected output**

| all_employees | high_earners | in_bengaluru |
|---|---|---|
| 12 | 4 | 3 |

**Step by step**

1. Conditional aggregates avoid three separate queries.

## Problem 151: Optimise: inspect the plan of a join.

**Difficulty:** Advanced

**Table structure**

- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)
- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))

**Sample records** (first 3 rows)

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

**Query**

```sql
EXPLAIN FORMAT=TREE SELECT o.order_id FROM orders o JOIN customers c USING(customer_id) WHERE c.customer_id=1;
```

**Expected output**

| EXPLAIN |
|---|
| -> Covering index lookup on o using customer_id (customer_id=1)  (cost=0.55 rows=3)  |

**Step by step**

1. Run EXPLAIN.
2. Read the access method of each table.

## Problem 152: Show each employee's salary difference from the next higher paid colleague.

**Difficulty:** Advanced

**Table structure**

- `employees`(employee_id int PK, employee_name varchar(50), email varchar(80), department_id int, manager_id int, salary decimal(10,2), hire_date date, city varchar(50))

**Sample records** (first 3 rows)

`employees`

| employee_id | employee_name | email | department_id | manager_id | salary | hire_date | city |
|---|---|---|---|---|---|---|---|
| 1 | Anita Rao | anita@example.com | 1 | NULL | 120000.00 | 2019-03-15 | Bengaluru |
| 2 | Rahul Sharma | rahul@example.com | 1 | 1 | 85000.00 | 2021-07-01 | Bengaluru |
| 3 | Kamal Basha | kamal@example.com | 2 | 1 | 70000.00 | 2023-01-10 | Anantapur |

**Query**

```sql
SELECT employee_name, salary, LAG(salary) OVER(ORDER BY salary DESC, employee_id) - salary AS gap FROM employees ORDER BY salary DESC, employee_id;
```

**Expected output**

| employee_name | salary | gap |
|---|---|---|
| Anita Rao | 120000.00 | NULL |
| Vikram Singh | 90000.00 | 30000.00 |
| Rahul Sharma | 85000.00 | 5000.00 |
| Arjun Reddy | 85000.00 | 0.00 |
| Suresh Kumar | 78000.00 | 7000.00 |
| Divya Menon | 72000.00 | 6000.00 |
| Kamal Basha | 70000.00 | 2000.00 |
| Priya Nair | 65000.00 | 5000.00 |
| Meera Das | 60000.00 | 5000.00 |
| Sneha Iyer | 55000.00 | 5000.00 |
| Farhan Ali | 55000.00 | 0.00 |
| Neha Gupta | 50000.00 | 5000.00 |

**Step by step**

1. Sort by salary.
2. Read the previous row.
3. Subtract.

## Problem 153: Show the first purchase date of each customer beside every order.

**Difficulty:** Advanced

**Table structure**

- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))

**Sample records** (first 3 rows)

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

**Query**

```sql
SELECT customer_id, order_id, order_date, FIRST_VALUE(order_date) OVER(PARTITION BY customer_id ORDER BY order_date) AS first_purchase FROM orders ORDER BY customer_id, order_date;
```

**Expected output**

| customer_id | order_id | order_date | first_purchase |
|---|---|---|---|
| 1 | 1001 | 2025-01-12 | 2025-01-12 |
| 1 | 1004 | 2025-02-18 | 2025-01-12 |
| 1 | 1009 | 2025-05-09 | 2025-01-12 |
| 2 | 1002 | 2025-01-25 | 2025-01-25 |
| 2 | 1007 | 2025-04-02 | 2025-01-25 |
| 3 | 1003 | 2025-02-03 | 2025-02-03 |
| 3 | 1012 | 2025-06-27 | 2025-02-03 |
| 4 | 1005 | 2025-03-07 | 2025-03-07 |
| 5 | 1006 | 2025-03-15 | 2025-03-15 |
| 5 | 1011 | 2025-06-14 | 2025-03-15 |
| 6 | 1008 | 2025-04-22 | 2025-04-22 |
| 7 | 1010 | 2025-05-30 | 2025-05-30 |

**Step by step**

1. Partition by customer.
2. Take the first date.

## Problem 154: Find months whose revenue fell compared with the previous month.

**Difficulty:** Advanced

**Table structure**

- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
WITH m AS (SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS mth, SUM(i.quantity*i.unit_price) AS revenue FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY mth), c AS (SELECT mth, revenue, LAG(revenue) OVER(ORDER BY mth) AS previous_revenue FROM m) SELECT * FROM c WHERE revenue<previous_revenue ORDER BY mth;
```

**Expected output**

| mth | revenue | previous_revenue |
|---|---|---|
| 2025-02 | 11500.00 | 86200.00 |
| 2025-04 | 49100.00 | 108000.00 |
| 2025-06 | 9300.00 | 55000.00 |

**Step by step**

1. Monthly revenue.
2. Previous value.
3. Keep drops.

## Problem 155: Find the top 3 customers and their share of revenue.

**Difficulty:** Advanced

**Table structure**

- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
WITH cr AS (SELECT o.customer_id, SUM(i.quantity*i.unit_price) AS revenue FROM orders o JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY o.customer_id) SELECT customer_id, revenue, ROUND(100*revenue/SUM(revenue) OVER(),2) AS pct FROM cr ORDER BY revenue DESC LIMIT 3;
```

**Expected output**

| customer_id | revenue | pct |
|---|---|---|
| 5 | 117300.00 | 36.76 |
| 1 | 117200.00 | 36.73 |
| 2 | 40100.00 | 12.57 |

**Step by step**

1. Revenue per customer.
2. Window share.
3. Top three.

## Problem 156: Split employees into salary quartiles and count each.

**Difficulty:** Advanced

**Table structure**

- `employees`(employee_id int PK, employee_name varchar(50), email varchar(80), department_id int, manager_id int, salary decimal(10,2), hire_date date, city varchar(50))

**Sample records** (first 3 rows)

`employees`

| employee_id | employee_name | email | department_id | manager_id | salary | hire_date | city |
|---|---|---|---|---|---|---|---|
| 1 | Anita Rao | anita@example.com | 1 | NULL | 120000.00 | 2019-03-15 | Bengaluru |
| 2 | Rahul Sharma | rahul@example.com | 1 | 1 | 85000.00 | 2021-07-01 | Bengaluru |
| 3 | Kamal Basha | kamal@example.com | 2 | 1 | 70000.00 | 2023-01-10 | Anantapur |

**Query**

```sql
WITH q AS (SELECT NTILE(4) OVER(ORDER BY salary, employee_id) AS quartile, salary FROM employees) SELECT quartile, COUNT(*) AS n, MIN(salary) AS low, MAX(salary) AS high FROM q GROUP BY quartile ORDER BY quartile;
```

**Expected output**

| quartile | n | low | high |
|---|---|---|---|
| 1 | 3 | 50000.00 | 55000.00 |
| 2 | 3 | 60000.00 | 70000.00 |
| 3 | 3 | 72000.00 | 85000.00 |
| 4 | 3 | 85000.00 | 120000.00 |

**Step by step**

1. Assign quartiles.
2. Summarise each.

## Problem 157: Show each department's payroll as a percentage of the total.

**Difficulty:** Advanced

**Table structure**

- `employees`(employee_id int PK, employee_name varchar(50), email varchar(80), department_id int, manager_id int, salary decimal(10,2), hire_date date, city varchar(50))

**Sample records** (first 3 rows)

`employees`

| employee_id | employee_name | email | department_id | manager_id | salary | hire_date | city |
|---|---|---|---|---|---|---|---|
| 1 | Anita Rao | anita@example.com | 1 | NULL | 120000.00 | 2019-03-15 | Bengaluru |
| 2 | Rahul Sharma | rahul@example.com | 1 | 1 | 85000.00 | 2021-07-01 | Bengaluru |
| 3 | Kamal Basha | kamal@example.com | 2 | 1 | 70000.00 | 2023-01-10 | Anantapur |

**Query**

```sql
SELECT department_id, SUM(salary) AS payroll, ROUND(100*SUM(salary)/SUM(SUM(salary)) OVER(),2) AS pct FROM employees GROUP BY department_id ORDER BY department_id;
```

**Expected output**

| department_id | payroll | pct |
|---|---|---|
| NULL | 50000.00 | 5.65 |
| 1 | 368000.00 | 41.58 |
| 2 | 207000.00 | 23.39 |
| 3 | 200000.00 | 22.60 |
| 4 | 60000.00 | 6.78 |

**Step by step**

1. Group payroll.
2. Window over the group totals.

## Problem 158: Find the longest-serving employee of each city.

**Difficulty:** Advanced

**Table structure**

- `employees`(employee_id int PK, employee_name varchar(50), email varchar(80), department_id int, manager_id int, salary decimal(10,2), hire_date date, city varchar(50))

**Sample records** (first 3 rows)

`employees`

| employee_id | employee_name | email | department_id | manager_id | salary | hire_date | city |
|---|---|---|---|---|---|---|---|
| 1 | Anita Rao | anita@example.com | 1 | NULL | 120000.00 | 2019-03-15 | Bengaluru |
| 2 | Rahul Sharma | rahul@example.com | 1 | 1 | 85000.00 | 2021-07-01 | Bengaluru |
| 3 | Kamal Basha | kamal@example.com | 2 | 1 | 70000.00 | 2023-01-10 | Anantapur |

**Query**

```sql
WITH r AS (SELECT city, employee_name, hire_date, ROW_NUMBER() OVER(PARTITION BY city ORDER BY hire_date, employee_id) AS rn FROM employees WHERE city IS NOT NULL) SELECT city, employee_name, hire_date FROM r WHERE rn=1 ORDER BY city;
```

**Expected output**

| city | employee_name | hire_date |
|---|---|---|
| Anantapur | Kamal Basha | 2023-01-10 |
| Bengaluru | Anita Rao | 2019-03-15 |
| Chennai | Sneha Iyer | 2023-06-05 |
| Delhi | Neha Gupta | 2024-07-01 |
| Hyderabad | Arjun Reddy | 2022-02-14 |
| Mumbai | Vikram Singh | 2020-05-25 |

**Step by step**

1. Number by hire date within city.
2. Keep first.

## Problem 159: Find products ordered by more than one customer.

**Difficulty:** Advanced

**Table structure**

- `products`(product_id int PK, product_name varchar(60), category varchar(30), price decimal(10,2), stock int)
- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`products`

| product_id | product_name | category | price | stock |
|---|---|---|---|---|
| 101 | Laptop | Electronics | 55000.00 | 15 |
| 102 | Mouse | Electronics | 600.00 | 200 |
| 103 | Keyboard | Electronics | 1200.00 | 120 |

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
SELECT p.product_name, COUNT(DISTINCT o.customer_id) AS buyers FROM products p JOIN order_items i USING(product_id) JOIN orders o USING(order_id) GROUP BY p.product_id, p.product_name HAVING COUNT(DISTINCT o.customer_id)>1 ORDER BY buyers DESC, p.product_name;
```

**Expected output**

| product_name | buyers |
|---|---|
| Mouse | 3 |
| Office Chair | 3 |
| Desk | 2 |
| Keyboard | 2 |
| Laptop | 2 |
| Notebook | 2 |

**Step by step**

1. Count distinct buyers.
2. Filter.

## Problem 160: Show the delivered revenue and order count for each customer including zeros.

**Difficulty:** Advanced

**Table structure**

- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)
- `orders`(order_id int PK, customer_id int, order_date date, status varchar(20))
- `order_items`(order_item_id int PK, order_id int, product_id int, quantity int, unit_price decimal(10,2))

**Sample records** (first 3 rows)

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

`orders`

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |

`order_items`

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |

**Query**

```sql
SELECT c.customer_name, COUNT(DISTINCT o.order_id) AS delivered_orders, COALESCE(SUM(i.quantity*i.unit_price),0) AS revenue FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id AND o.status='Delivered' LEFT JOIN order_items i ON i.order_id=o.order_id GROUP BY c.customer_id, c.customer_name ORDER BY revenue DESC, c.customer_name;
```

**Expected output**

| customer_name | delivered_orders | revenue |
|---|---|---|
| Esha Retail | 2 | 117300.00 |
| Asha Traders | 3 | 117200.00 |
| Bharat Stores | 2 | 40100.00 |
| Ganesh Rao | 1 | 39000.00 |
| Chitra Mart | 1 | 5500.00 |
| Deepak Jain | 0 | 0.00 |
| Harini S | 0 | 0.00 |
| Imran Khan | 0 | 0.00 |

**Step by step**

1. Keep the status test in ON.
2. Count and sum.
3. Zero-fill.
