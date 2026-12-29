# Beginner problems

Load the sample database first ([setup guide](../../DATABASE_SETUP_GUIDE.md)). Full table contents: [table_reference.md](table_reference.md).

## Problem 1: Show all employees.

**Difficulty:** Beginner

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
SELECT employee_id, employee_name, salary FROM employees ORDER BY employee_id;
```

**Expected output**

| employee_id | employee_name | salary |
|---|---|---|
| 1 | Anita Rao | 120000.00 |
| 2 | Rahul Sharma | 85000.00 |
| 3 | Kamal Basha | 70000.00 |
| 4 | Priya Nair | 65000.00 |
| 5 | Vikram Singh | 90000.00 |
| 6 | Sneha Iyer | 55000.00 |
| 7 | Arjun Reddy | 85000.00 |
| 8 | Meera Das | 60000.00 |
| 9 | Farhan Ali | 55000.00 |
| 10 | Divya Menon | 72000.00 |
| 11 | Suresh Kumar | 78000.00 |
| 12 | Neha Gupta | 50000.00 |

**Step by step**

1. Read employees.
2. Pick three columns.
3. Sort by id.

## Problem 2: List product names and prices.

**Difficulty:** Beginner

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
SELECT product_name, price FROM products ORDER BY product_id;
```

**Expected output**

| product_name | price |
|---|---|
| Laptop | 55000.00 |
| Mouse | 600.00 |
| Keyboard | 1200.00 |
| Office Chair | 7500.00 |
| Desk | 12000.00 |
| Notebook | 80.00 |
| Pen Pack | 150.00 |
| Monitor | 14000.00 |

**Step by step**

1. Read products.
2. Select two columns.
3. Sort by id.

## Problem 3: Show all customers with their city.

**Difficulty:** Beginner

**Table structure**

- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)

**Sample records** (first 3 rows)

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

**Query**

```sql
SELECT customer_name, city FROM customers ORDER BY customer_id;
```

**Expected output**

| customer_name | city |
|---|---|
| Asha Traders | Bengaluru |
| Bharat Stores | Mumbai |
| Chitra Mart | Chennai |
| Deepak Jain | Delhi |
| Esha Retail | Bengaluru |
| Ganesh Rao | Hyderabad |
| Harini S | Chennai |
| Imran Khan | Pune |

**Step by step**

1. Read customers.
2. Select columns.
3. Sort by id.

## Problem 4: List all courses with credits.

**Difficulty:** Beginner

**Table structure**

- `courses`(course_id int PK, course_name varchar(50), credits int)

**Sample records** (first 3 rows)

`courses`

| course_id | course_name | credits |
|---|---|---|
| 1 | SQL Fundamentals | 3 |
| 2 | Python Programming | 4 |
| 3 | Statistics | 3 |

**Query**

```sql
SELECT course_name, credits FROM courses ORDER BY course_id;
```

**Expected output**

| course_name | credits |
|---|---|
| SQL Fundamentals | 3 |
| Python Programming | 4 |
| Statistics | 3 |
| Machine Learning | 4 |

**Step by step**

1. Read courses.
2. Select columns.
3. Sort.

## Problem 5: Show department names and locations.

**Difficulty:** Beginner

**Table structure**

- `departments`(department_id int PK, department_name varchar(50), location varchar(50))

**Sample records** (first 3 rows)

`departments`

| department_id | department_name | location |
|---|---|---|
| 1 | Engineering | Bengaluru |
| 2 | Data Analytics | Hyderabad |
| 3 | Sales | Mumbai |

**Query**

```sql
SELECT department_name, location FROM departments ORDER BY department_name;
```

**Expected output**

| department_name | location |
|---|---|
| Data Analytics | Hyderabad |
| Engineering | Bengaluru |
| Human Resources | Chennai |
| Legal | Delhi |
| Sales | Mumbai |

**Step by step**

1. Read departments.
2. Sort by name.

## Problem 6: Find employees earning more than 75000.

**Difficulty:** Beginner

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
SELECT employee_name, salary FROM employees WHERE salary > 75000 ORDER BY salary DESC, employee_id;
```

**Expected output**

| employee_name | salary |
|---|---|
| Anita Rao | 120000.00 |
| Vikram Singh | 90000.00 |
| Rahul Sharma | 85000.00 |
| Arjun Reddy | 85000.00 |
| Suresh Kumar | 78000.00 |

**Step by step**

1. Filter salary.
2. Sort high to low.

## Problem 7: Find employees in department 3.

**Difficulty:** Beginner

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
SELECT employee_name FROM employees WHERE department_id = 3 ORDER BY employee_id;
```

**Expected output**

| employee_name |
|---|
| Vikram Singh |
| Sneha Iyer |
| Farhan Ali |

**Step by step**

1. Filter department.
2. Sort.

## Problem 8: Find products priced under 1000.

**Difficulty:** Beginner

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
SELECT product_name, price FROM products WHERE price < 1000 ORDER BY price;
```

**Expected output**

| product_name | price |
|---|---|
| Notebook | 80.00 |
| Pen Pack | 150.00 |
| Mouse | 600.00 |

**Step by step**

1. Filter price.
2. Sort ascending.

## Problem 9: Find customers from Chennai.

**Difficulty:** Beginner

**Table structure**

- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)

**Sample records** (first 3 rows)

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

**Query**

```sql
SELECT customer_name FROM customers WHERE city = 'Chennai' ORDER BY customer_id;
```

**Expected output**

| customer_name |
|---|
| Chitra Mart |
| Harini S |

**Step by step**

1. Filter city.
2. Sort.

## Problem 10: Find students older than 21.

**Difficulty:** Beginner

**Table structure**

- `students`(student_id int PK, student_name varchar(50), city varchar(50), age int, admission_date date)

**Sample records** (first 3 rows)

`students`

| student_id | student_name | city | age | admission_date |
|---|---|---|---|---|
| 1 | Aarav | Bengaluru | 21 | 2023-08-01 |
| 2 | Bhavya | Anantapur | 20 | 2023-08-01 |
| 3 | Charan | Hyderabad | 22 | 2022-08-01 |

**Query**

```sql
SELECT student_name, age FROM students WHERE age > 21 ORDER BY age DESC, student_name;
```

**Expected output**

| student_name | age |
|---|---|
| Eshan | 23 |
| Charan | 22 |

**Step by step**

1. Filter age.
2. Sort.

## Problem 11: Find orders that are still pending.

**Difficulty:** Beginner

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
SELECT order_id, order_date FROM orders WHERE status = 'Pending' ORDER BY order_id;
```

**Expected output**

| order_id | order_date |
|---|---|
| 1010 | 2025-05-30 |
| 1012 | 2025-06-27 |

**Step by step**

1. Filter status.
2. Sort.

## Problem 12: Find employees hired in 2023.

**Difficulty:** Beginner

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
SELECT employee_name, hire_date FROM employees WHERE hire_date >= '2023-01-01' AND hire_date < '2024-01-01' ORDER BY hire_date;
```

**Expected output**

| employee_name | hire_date |
|---|---|
| Kamal Basha | 2023-01-10 |
| Sneha Iyer | 2023-06-05 |
| Suresh Kumar | 2023-08-21 |

**Step by step**

1. Use a half-open date range.
2. Sort by date.

**Alternative solution**

```sql
SELECT employee_name, hire_date FROM employees WHERE YEAR(hire_date)=2023 ORDER BY hire_date;
```

## Problem 13: List distinct customer cities.

**Difficulty:** Beginner

**Table structure**

- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)

**Sample records** (first 3 rows)

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

**Query**

```sql
SELECT DISTINCT city FROM customers ORDER BY city;
```

**Expected output**

| city |
|---|
| Bengaluru |
| Chennai |
| Delhi |
| Hyderabad |
| Mumbai |
| Pune |

**Step by step**

1. Take the city column.
2. Remove duplicates.
3. Sort.

**Alternative solution**

```sql
SELECT city FROM customers GROUP BY city ORDER BY city;
```

## Problem 14: List distinct product categories.

**Difficulty:** Beginner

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
SELECT DISTINCT category FROM products ORDER BY category;
```

**Expected output**

| category |
|---|
| Electronics |
| Furniture |
| Stationery |

**Step by step**

1. Select category.
2. Deduplicate.
3. Sort.

## Problem 15: List distinct order statuses.

**Difficulty:** Beginner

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
SELECT DISTINCT status FROM orders ORDER BY status;
```

**Expected output**

| status |
|---|
| Cancelled |
| Delivered |
| Pending |

**Step by step**

1. Select status.
2. Deduplicate.
3. Sort.

## Problem 16: List distinct months that had orders.

**Difficulty:** Beginner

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
SELECT DISTINCT MONTH(order_date) AS month_no FROM orders ORDER BY month_no;
```

**Expected output**

| month_no |
|---|
| 1 |
| 2 |
| 3 |
| 4 |
| 5 |
| 6 |

**Step by step**

1. Extract month.
2. Deduplicate.
3. Sort.

## Problem 17: List employees from highest to lowest salary.

**Difficulty:** Beginner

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
SELECT employee_name, salary FROM employees ORDER BY salary DESC, employee_name;
```

**Expected output**

| employee_name | salary |
|---|---|
| Anita Rao | 120000.00 |
| Vikram Singh | 90000.00 |
| Arjun Reddy | 85000.00 |
| Rahul Sharma | 85000.00 |
| Suresh Kumar | 78000.00 |
| Divya Menon | 72000.00 |
| Kamal Basha | 70000.00 |
| Priya Nair | 65000.00 |
| Meera Das | 60000.00 |
| Farhan Ali | 55000.00 |
| Sneha Iyer | 55000.00 |
| Neha Gupta | 50000.00 |

**Step by step**

1. Sort by salary descending.
2. Break ties by name.

## Problem 18: List students by admission date, newest first.

**Difficulty:** Beginner

**Table structure**

- `students`(student_id int PK, student_name varchar(50), city varchar(50), age int, admission_date date)

**Sample records** (first 3 rows)

`students`

| student_id | student_name | city | age | admission_date |
|---|---|---|---|---|
| 1 | Aarav | Bengaluru | 21 | 2023-08-01 |
| 2 | Bhavya | Anantapur | 20 | 2023-08-01 |
| 3 | Charan | Hyderabad | 22 | 2022-08-01 |

**Query**

```sql
SELECT student_name, admission_date FROM students ORDER BY admission_date DESC, student_name;
```

**Expected output**

| student_name | admission_date |
|---|---|
| Fathima | 2024-08-01 |
| Gokul | 2024-08-01 |
| Aarav | 2023-08-01 |
| Bhavya | 2023-08-01 |
| Deepika | 2023-08-01 |
| Charan | 2022-08-01 |
| Eshan | 2022-08-01 |

**Step by step**

1. Sort by date descending.
2. Then name.

## Problem 19: List products by category, then price descending.

**Difficulty:** Beginner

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
SELECT category, product_name, price FROM products ORDER BY category, price DESC;
```

**Expected output**

| category | product_name | price |
|---|---|---|
| Electronics | Laptop | 55000.00 |
| Electronics | Monitor | 14000.00 |
| Electronics | Keyboard | 1200.00 |
| Electronics | Mouse | 600.00 |
| Furniture | Desk | 12000.00 |
| Furniture | Office Chair | 7500.00 |
| Stationery | Pen Pack | 150.00 |
| Stationery | Notebook | 80.00 |

**Step by step**

1. Sort by two columns.

## Problem 20: Show the three most expensive products.

**Difficulty:** Beginner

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
SELECT product_name, price FROM products ORDER BY price DESC LIMIT 3;
```

**Expected output**

| product_name | price |
|---|---|
| Laptop | 55000.00 |
| Monitor | 14000.00 |
| Desk | 12000.00 |

**Step by step**

1. Sort by price.
2. Keep three rows.

## Problem 21: Show the five earliest orders.

**Difficulty:** Beginner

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
SELECT order_id, order_date FROM orders ORDER BY order_date, order_id LIMIT 5;
```

**Expected output**

| order_id | order_date |
|---|---|
| 1001 | 2025-01-12 |
| 1002 | 2025-01-25 |
| 1003 | 2025-02-03 |
| 1004 | 2025-02-18 |
| 1005 | 2025-03-07 |

**Step by step**

1. Sort by date.
2. Limit five.

## Problem 22: Show the youngest student.

**Difficulty:** Beginner

**Table structure**

- `students`(student_id int PK, student_name varchar(50), city varchar(50), age int, admission_date date)

**Sample records** (first 3 rows)

`students`

| student_id | student_name | city | age | admission_date |
|---|---|---|---|---|
| 1 | Aarav | Bengaluru | 21 | 2023-08-01 |
| 2 | Bhavya | Anantapur | 20 | 2023-08-01 |
| 3 | Charan | Hyderabad | 22 | 2022-08-01 |

**Query**

```sql
SELECT student_name, age FROM students ORDER BY age, student_id LIMIT 1;
```

**Expected output**

| student_name | age |
|---|---|
| Gokul | 19 |

**Step by step**

1. Sort by age.
2. Take one.

## Problem 23: Show employees ranked 4th to 6th by id.

**Difficulty:** Beginner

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
SELECT employee_id, employee_name FROM employees ORDER BY employee_id LIMIT 3 OFFSET 3;
```

**Expected output**

| employee_id | employee_name |
|---|---|
| 4 | Priya Nair |
| 5 | Vikram Singh |
| 6 | Sneha Iyer |

**Step by step**

1. Sort by id.
2. Skip three.
3. Take three.

## Problem 24: Find employees with salary between 55000 and 70000.

**Difficulty:** Beginner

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
SELECT employee_name, salary FROM employees WHERE salary BETWEEN 55000 AND 70000 ORDER BY salary, employee_id;
```

**Expected output**

| employee_name | salary |
|---|---|
| Sneha Iyer | 55000.00 |
| Farhan Ali | 55000.00 |
| Meera Das | 60000.00 |
| Priya Nair | 65000.00 |
| Kamal Basha | 70000.00 |

**Step by step**

1. Apply inclusive range.
2. Sort.

**Alternative solution**

```sql
SELECT employee_name, salary FROM employees WHERE salary >= 55000 AND salary <= 70000 ORDER BY salary, employee_id;
```

## Problem 25: Find customers from Mumbai, Delhi or Pune.

**Difficulty:** Beginner

**Table structure**

- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)

**Sample records** (first 3 rows)

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

**Query**

```sql
SELECT customer_name, city FROM customers WHERE city IN ('Mumbai','Delhi','Pune') ORDER BY customer_id;
```

**Expected output**

| customer_name | city |
|---|---|
| Bharat Stores | Mumbai |
| Deepak Jain | Delhi |
| Imran Khan | Pune |

**Step by step**

1. Match city against a list.

## Problem 26: Find products not in Electronics.

**Difficulty:** Beginner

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
SELECT product_name, category FROM products WHERE category NOT IN ('Electronics') ORDER BY product_id;
```

**Expected output**

| product_name | category |
|---|---|
| Office Chair | Furniture |
| Desk | Furniture |
| Notebook | Stationery |
| Pen Pack | Stationery |

**Step by step**

1. Exclude one category.

## Problem 27: Find employees whose name starts with A.

**Difficulty:** Beginner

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
SELECT employee_name FROM employees WHERE employee_name LIKE 'A%' ORDER BY employee_name;
```

**Expected output**

| employee_name |
|---|
| Anita Rao |
| Arjun Reddy |

**Step by step**

1. Pattern A followed by anything.

## Problem 28: Find customers whose name contains 'ar'.

**Difficulty:** Beginner

**Table structure**

- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)

**Sample records** (first 3 rows)

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

**Query**

```sql
SELECT customer_name FROM customers WHERE customer_name LIKE '%ar%' ORDER BY customer_name;
```

**Expected output**

| customer_name |
|---|
| Bharat Stores |
| Chitra Mart |
| Harini S |

**Step by step**

1. Wildcard on both sides.

## Problem 29: Find students whose city is unknown.

**Difficulty:** Beginner

**Table structure**

- `students`(student_id int PK, student_name varchar(50), city varchar(50), age int, admission_date date)

**Sample records** (first 3 rows)

`students`

| student_id | student_name | city | age | admission_date |
|---|---|---|---|---|
| 1 | Aarav | Bengaluru | 21 | 2023-08-01 |
| 2 | Bhavya | Anantapur | 20 | 2023-08-01 |
| 3 | Charan | Hyderabad | 22 | 2022-08-01 |

**Query**

```sql
SELECT student_name FROM students WHERE city IS NULL;
```

**Expected output**

| student_name |
|---|
| Eshan |

**Step by step**

1. Test with IS NULL.

## Problem 30: Find customers that have an email.

**Difficulty:** Beginner

**Table structure**

- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)

**Sample records** (first 3 rows)

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

**Query**

```sql
SELECT customer_name, email FROM customers WHERE email IS NOT NULL ORDER BY customer_id;
```

**Expected output**

| customer_name | email |
|---|---|
| Asha Traders | asha@example.com |
| Bharat Stores | bharat@example.com |
| Deepak Jain | deepak@example.com |
| Esha Retail | esha@example.com |
| Ganesh Rao | ganesh@example.com |
| Imran Khan | imran@example.com |

**Step by step**

1. Test with IS NOT NULL.

## Problem 31: Find enrollments not yet graded.

**Difficulty:** Beginner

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
SELECT enrollment_id, student_id, course_id FROM enrollments WHERE marks IS NULL;
```

**Expected output**

| enrollment_id | student_id | course_id |
|---|---|---|
| 11 | 5 | 2 |

**Step by step**

1. Test marks for NULL.

## Problem 32: Calculate the stock value of each product.

**Difficulty:** Beginner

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
SELECT product_name, price * stock AS stock_value FROM products ORDER BY product_id;
```

**Expected output**

| product_name | stock_value |
|---|---|
| Laptop | 825000.00 |
| Mouse | 120000.00 |
| Keyboard | 144000.00 |
| Office Chair | 225000.00 |
| Desk | 120000.00 |
| Notebook | 40000.00 |
| Pen Pack | 0.00 |
| Monitor | 350000.00 |

**Step by step**

1. Multiply price by stock.
2. Name the column.

## Problem 33: Show annual salary of each employee.

**Difficulty:** Beginner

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
SELECT employee_name, salary * 12 AS annual_salary FROM employees ORDER BY employee_id;
```

**Expected output**

| employee_name | annual_salary |
|---|---|
| Anita Rao | 1440000.00 |
| Rahul Sharma | 1020000.00 |
| Kamal Basha | 840000.00 |
| Priya Nair | 780000.00 |
| Vikram Singh | 1080000.00 |
| Sneha Iyer | 660000.00 |
| Arjun Reddy | 1020000.00 |
| Meera Das | 720000.00 |
| Farhan Ali | 660000.00 |
| Divya Menon | 864000.00 |
| Suresh Kumar | 936000.00 |
| Neha Gupta | 600000.00 |

**Step by step**

1. Multiply by twelve.

## Problem 34: Find out-of-stock products or products above 50000.

**Difficulty:** Beginner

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
SELECT product_name, price, stock FROM products WHERE stock = 0 OR price > 50000 ORDER BY product_id;
```

**Expected output**

| product_name | price | stock |
|---|---|---|
| Laptop | 55000.00 | 15 |
| Pen Pack | 150.00 | 0 |

**Step by step**

1. Two conditions joined by OR.

## Problem 35: Show student names in upper case.

**Difficulty:** Beginner

**Table structure**

- `students`(student_id int PK, student_name varchar(50), city varchar(50), age int, admission_date date)

**Sample records** (first 3 rows)

`students`

| student_id | student_name | city | age | admission_date |
|---|---|---|---|---|
| 1 | Aarav | Bengaluru | 21 | 2023-08-01 |
| 2 | Bhavya | Anantapur | 20 | 2023-08-01 |
| 3 | Charan | Hyderabad | 22 | 2022-08-01 |

**Query**

```sql
SELECT UPPER(student_name) AS student_name FROM students ORDER BY student_id;
```

**Expected output**

| student_name |
|---|
| AARAV |
| BHAVYA |
| CHARAN |
| DEEPIKA |
| ESHAN |
| FATHIMA |
| GOKUL |

**Step by step**

1. Apply UPPER to each name.

## Problem 36: Show each customer name and its length.

**Difficulty:** Beginner

**Table structure**

- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)

**Sample records** (first 3 rows)

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

**Query**

```sql
SELECT customer_name, CHAR_LENGTH(customer_name) AS length_chars FROM customers ORDER BY customer_id;
```

**Expected output**

| customer_name | length_chars |
|---|---|
| Asha Traders | 12 |
| Bharat Stores | 13 |
| Chitra Mart | 11 |
| Deepak Jain | 11 |
| Esha Retail | 11 |
| Ganesh Rao | 10 |
| Harini S | 8 |
| Imran Khan | 10 |

**Step by step**

1. Count characters.

## Problem 37: Combine department name and location.

**Difficulty:** Beginner

**Table structure**

- `departments`(department_id int PK, department_name varchar(50), location varchar(50))

**Sample records** (first 3 rows)

`departments`

| department_id | department_name | location |
|---|---|---|
| 1 | Engineering | Bengaluru |
| 2 | Data Analytics | Hyderabad |
| 3 | Sales | Mumbai |

**Query**

```sql
SELECT CONCAT(department_name, ' - ', location) AS label FROM departments ORDER BY department_id;
```

**Expected output**

| label |
|---|
| Engineering - Bengaluru |
| Data Analytics - Hyderabad |
| Sales - Mumbai |
| Human Resources - Chennai |
| Legal - Delhi |

**Step by step**

1. Concatenate with a separator.

## Problem 38: Extract each employee's email domain.

**Difficulty:** Beginner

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
SELECT employee_name, SUBSTRING_INDEX(email,'@',-1) AS domain_name FROM employees ORDER BY employee_id LIMIT 5;
```

**Expected output**

| employee_name | domain_name |
|---|---|
| Anita Rao | example.com |
| Rahul Sharma | example.com |
| Kamal Basha | example.com |
| Priya Nair | example.com |
| Vikram Singh | example.com |

**Step by step**

1. Take text after the @ sign.

## Problem 39: Show a three-letter code for each course.

**Difficulty:** Beginner

**Table structure**

- `courses`(course_id int PK, course_name varchar(50), credits int)

**Sample records** (first 3 rows)

`courses`

| course_id | course_name | credits |
|---|---|---|
| 1 | SQL Fundamentals | 3 |
| 2 | Python Programming | 4 |
| 3 | Statistics | 3 |

**Query**

```sql
SELECT course_name, UPPER(LEFT(course_name,3)) AS code FROM courses ORDER BY course_id;
```

**Expected output**

| course_name | code |
|---|---|
| SQL Fundamentals | SQL |
| Python Programming | PYT |
| Statistics | STA |
| Machine Learning | MAC |

**Step by step**

1. Take three characters.
2. Upper-case them.

## Problem 40: Show product prices with 18 percent tax, rounded.

**Difficulty:** Beginner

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
SELECT product_name, ROUND(price * 1.18, 2) AS price_with_tax FROM products ORDER BY product_id;
```

**Expected output**

| product_name | price_with_tax |
|---|---|
| Laptop | 64900.00 |
| Mouse | 708.00 |
| Keyboard | 1416.00 |
| Office Chair | 8850.00 |
| Desk | 14160.00 |
| Notebook | 94.40 |
| Pen Pack | 177.00 |
| Monitor | 16520.00 |

**Step by step**

1. Multiply.
2. Round to two places.

## Problem 41: Show the joining year of each employee.

**Difficulty:** Beginner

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
SELECT employee_name, YEAR(hire_date) AS join_year FROM employees ORDER BY join_year, employee_id;
```

**Expected output**

| employee_name | join_year |
|---|---|
| Anita Rao | 2019 |
| Vikram Singh | 2020 |
| Rahul Sharma | 2021 |
| Meera Das | 2021 |
| Priya Nair | 2022 |
| Arjun Reddy | 2022 |
| Kamal Basha | 2023 |
| Sneha Iyer | 2023 |
| Suresh Kumar | 2023 |
| Farhan Ali | 2024 |
| Divya Menon | 2024 |
| Neha Gupta | 2024 |

**Step by step**

1. Extract year.
2. Sort.

## Problem 42: Show days from each order to 30 June 2025.

**Difficulty:** Beginner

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
SELECT order_id, DATEDIFF('2025-06-30', order_date) AS days_old FROM orders ORDER BY order_id;
```

**Expected output**

| order_id | days_old |
|---|---|
| 1001 | 169 |
| 1002 | 156 |
| 1003 | 147 |
| 1004 | 132 |
| 1005 | 115 |
| 1006 | 107 |
| 1007 | 89 |
| 1008 | 69 |
| 1009 | 52 |
| 1010 | 31 |
| 1011 | 16 |
| 1012 | 3 |

**Step by step**

1. Subtract dates in days.

## Problem 43: Show the expected delivery date, 5 days after ordering.

**Difficulty:** Beginner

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
SELECT order_id, DATE_ADD(order_date, INTERVAL 5 DAY) AS delivery_date FROM orders ORDER BY order_id;
```

**Expected output**

| order_id | delivery_date |
|---|---|
| 1001 | 2025-01-17 |
| 1002 | 2025-01-30 |
| 1003 | 2025-02-08 |
| 1004 | 2025-02-23 |
| 1005 | 2025-03-12 |
| 1006 | 2025-03-20 |
| 1007 | 2025-04-07 |
| 1008 | 2025-04-27 |
| 1009 | 2025-05-14 |
| 1010 | 2025-06-04 |
| 1011 | 2025-06-19 |
| 1012 | 2025-07-02 |

**Step by step**

1. Add an interval.

## Problem 44: Replace missing cities with 'Unknown'.

**Difficulty:** Beginner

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
SELECT employee_name, COALESCE(city,'Unknown') AS city FROM employees ORDER BY employee_id;
```

**Expected output**

| employee_name | city |
|---|---|
| Anita Rao | Bengaluru |
| Rahul Sharma | Bengaluru |
| Kamal Basha | Anantapur |
| Priya Nair | Hyderabad |
| Vikram Singh | Mumbai |
| Sneha Iyer | Chennai |
| Arjun Reddy | Hyderabad |
| Meera Das | Unknown |
| Farhan Ali | Mumbai |
| Divya Menon | Bengaluru |
| Suresh Kumar | Chennai |
| Neha Gupta | Delhi |

**Step by step**

1. Use the first non-NULL value.

## Problem 45: Count all employees.

**Difficulty:** Beginner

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
SELECT COUNT(*) AS total_employees FROM employees;
```

**Expected output**

| total_employees |
|---|
| 12 |

**Step by step**

1. Count rows.

## Problem 46: Find the average product price.

**Difficulty:** Beginner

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
SELECT ROUND(AVG(price),2) AS average_price FROM products;
```

**Expected output**

| average_price |
|---|
| 11316.25 |

**Step by step**

1. Average.
2. Round.

## Problem 47: Find the highest and lowest marks.

**Difficulty:** Beginner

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
SELECT MAX(marks) AS highest, MIN(marks) AS lowest FROM enrollments;
```

**Expected output**

| highest | lowest |
|---|---|
| 95 | 45 |

**Step by step**

1. Aggregate ignores NULL marks.

## Problem 48: Count employees per department.

**Difficulty:** Beginner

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
SELECT department_id, COUNT(*) AS employee_count FROM employees GROUP BY department_id ORDER BY department_id;
```

**Expected output**

| department_id | employee_count |
|---|---|
| NULL | 1 |
| 1 | 4 |
| 2 | 3 |
| 3 | 3 |
| 4 | 1 |

**Step by step**

1. Group by department.
2. Count each group.

## Problem 49: Count customers per city.

**Difficulty:** Beginner

**Table structure**

- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)

**Sample records** (first 3 rows)

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

**Query**

```sql
SELECT city, COUNT(*) AS customers_count FROM customers GROUP BY city ORDER BY city;
```

**Expected output**

| city | customers_count |
|---|---|
| Bengaluru | 2 |
| Chennai | 2 |
| Delhi | 1 |
| Hyderabad | 1 |
| Mumbai | 1 |
| Pune | 1 |

**Step by step**

1. Group by city.
2. Count.

## Problem 50: Total stock per category.

**Difficulty:** Beginner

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
SELECT category, SUM(stock) AS total_stock FROM products GROUP BY category ORDER BY category;
```

**Expected output**

| category | total_stock |
|---|---|
| Electronics | 360 |
| Furniture | 40 |
| Stationery | 500 |

**Step by step**

1. Group by category.
2. Sum stock.

## Problem 51: Count orders by status.

**Difficulty:** Beginner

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
SELECT status, COUNT(*) AS n FROM orders GROUP BY status ORDER BY status;
```

**Expected output**

| status | n |
|---|---|
| Cancelled | 1 |
| Delivered | 9 |
| Pending | 2 |

**Step by step**

1. Group by status.
2. Count.

## Problem 52: Count enrollments per course.

**Difficulty:** Beginner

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
SELECT course_id, COUNT(*) AS students_count FROM enrollments GROUP BY course_id ORDER BY course_id;
```

**Expected output**

| course_id | students_count |
|---|---|
| 1 | 5 |
| 2 | 4 |
| 3 | 3 |

**Step by step**

1. Group by course.
2. Count.

## Problem 53: Highest price in each category.

**Difficulty:** Beginner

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
SELECT category, MAX(price) AS highest_price FROM products GROUP BY category ORDER BY category;
```

**Expected output**

| category | highest_price |
|---|---|
| Electronics | 55000.00 |
| Furniture | 12000.00 |
| Stationery | 150.00 |

**Step by step**

1. Group.
2. Take maximum.

## Problem 54: Total units ordered for each product id.

**Difficulty:** Beginner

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
SELECT product_id, SUM(quantity) AS units FROM order_items GROUP BY product_id ORDER BY product_id;
```

**Expected output**

| product_id | units |
|---|---|
| 101 | 4 |
| 102 | 15 |
| 103 | 9 |
| 104 | 7 |
| 105 | 3 |
| 106 | 150 |
| 107 | 30 |

**Step by step**

1. Group by product.
2. Sum quantity.

## Problem 55: Average age of students by admission year.

**Difficulty:** Beginner

**Table structure**

- `students`(student_id int PK, student_name varchar(50), city varchar(50), age int, admission_date date)

**Sample records** (first 3 rows)

`students`

| student_id | student_name | city | age | admission_date |
|---|---|---|---|---|
| 1 | Aarav | Bengaluru | 21 | 2023-08-01 |
| 2 | Bhavya | Anantapur | 20 | 2023-08-01 |
| 3 | Charan | Hyderabad | 22 | 2022-08-01 |

**Query**

```sql
SELECT YEAR(admission_date) AS admission_year, ROUND(AVG(age),2) AS average_age FROM students GROUP BY admission_year ORDER BY admission_year;
```

**Expected output**

| admission_year | average_age |
|---|---|
| 2022 | 22.50 |
| 2023 | 20.67 |
| 2024 | 19.50 |

**Step by step**

1. Extract year.
2. Group.
3. Average.
