# Intermediate problems

Load the sample database first ([setup guide](../../DATABASE_SETUP_GUIDE.md)). Full table contents: [table_reference.md](table_reference.md).

## Problem 56: Show each employee with department name.

**Difficulty:** Intermediate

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
SELECT e.employee_name, d.department_name FROM employees e JOIN departments d ON d.department_id=e.department_id ORDER BY e.employee_id;
```

**Expected output**

| employee_name | department_name |
|---|---|
| Anita Rao | Engineering |
| Rahul Sharma | Engineering |
| Kamal Basha | Data Analytics |
| Priya Nair | Data Analytics |
| Vikram Singh | Sales |
| Sneha Iyer | Sales |
| Arjun Reddy | Engineering |
| Meera Das | Human Resources |
| Farhan Ali | Sales |
| Divya Menon | Data Analytics |
| Suresh Kumar | Engineering |

**Step by step**

1. Join on department id.
2. Select names.

## Problem 57: Show every employee, including those without a department.

**Difficulty:** Intermediate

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
SELECT e.employee_name, COALESCE(d.department_name,'Unassigned') AS department FROM employees e LEFT JOIN departments d USING(department_id) ORDER BY e.employee_id;
```

**Expected output**

| employee_name | department |
|---|---|
| Anita Rao | Engineering |
| Rahul Sharma | Engineering |
| Kamal Basha | Data Analytics |
| Priya Nair | Data Analytics |
| Vikram Singh | Sales |
| Sneha Iyer | Sales |
| Arjun Reddy | Engineering |
| Meera Das | Human Resources |
| Farhan Ali | Sales |
| Divya Menon | Data Analytics |
| Suresh Kumar | Engineering |
| Neha Gupta | Unassigned |

**Step by step**

1. Left join.
2. Replace NULL.

## Problem 58: List each order with the customer name.

**Difficulty:** Intermediate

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
SELECT o.order_id, c.customer_name, o.status FROM orders o JOIN customers c USING(customer_id) ORDER BY o.order_id;
```

**Expected output**

| order_id | customer_name | status |
|---|---|---|
| 1001 | Asha Traders | Delivered |
| 1002 | Bharat Stores | Delivered |
| 1003 | Chitra Mart | Delivered |
| 1004 | Asha Traders | Delivered |
| 1005 | Deepak Jain | Cancelled |
| 1006 | Esha Retail | Delivered |
| 1007 | Bharat Stores | Delivered |
| 1008 | Ganesh Rao | Delivered |
| 1009 | Asha Traders | Delivered |
| 1010 | Harini S | Pending |
| 1011 | Esha Retail | Delivered |
| 1012 | Chitra Mart | Pending |

**Step by step**

1. Join orders to customers.

## Problem 59: List order lines with product names.

**Difficulty:** Intermediate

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
SELECT i.order_id, p.product_name, i.quantity FROM order_items i JOIN products p USING(product_id) ORDER BY i.order_id, p.product_name;
```

**Expected output**

| order_id | product_name | quantity |
|---|---|---|
| 1001 | Laptop | 1 |
| 1001 | Mouse | 2 |
| 1002 | Office Chair | 4 |
| 1003 | Notebook | 50 |
| 1003 | Pen Pack | 10 |
| 1004 | Keyboard | 5 |
| 1005 | Desk | 1 |
| 1006 | Laptop | 2 |
| 1007 | Keyboard | 4 |
| 1007 | Mouse | 10 |
| 1008 | Desk | 2 |
| 1008 | Office Chair | 2 |
| 1009 | Laptop | 1 |
| 1010 | Notebook | 100 |
| 1011 | Mouse | 3 |
| 1011 | Office Chair | 1 |
| 1012 | Pen Pack | 20 |

**Step by step**

1. Join items to products.

## Problem 60: Show employees with their manager's name.

**Difficulty:** Intermediate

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
SELECT e.employee_name, m.employee_name AS manager_name FROM employees e LEFT JOIN employees m ON m.employee_id=e.manager_id ORDER BY e.employee_id;
```

**Expected output**

| employee_name | manager_name |
|---|---|
| Anita Rao | NULL |
| Rahul Sharma | Anita Rao |
| Kamal Basha | Anita Rao |
| Priya Nair | Kamal Basha |
| Vikram Singh | Anita Rao |
| Sneha Iyer | Vikram Singh |
| Arjun Reddy | Rahul Sharma |
| Meera Das | Anita Rao |
| Farhan Ali | Vikram Singh |
| Divya Menon | Kamal Basha |
| Suresh Kumar | Rahul Sharma |
| Neha Gupta | Anita Rao |

**Step by step**

1. Self join on manager id.

## Problem 61: Find departments with no employees.

**Difficulty:** Intermediate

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
SELECT d.department_name FROM departments d LEFT JOIN employees e USING(department_id) WHERE e.employee_id IS NULL;
```

**Expected output**

| department_name |
|---|
| Legal |

**Step by step**

1. Left join.
2. Keep unmatched.

**Alternative solution**

```sql
SELECT department_name FROM departments d WHERE NOT EXISTS (SELECT 1 FROM employees e WHERE e.department_id=d.department_id);
```

## Problem 62: Find customers who never ordered.

**Difficulty:** Intermediate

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
SELECT c.customer_name FROM customers c LEFT JOIN orders o USING(customer_id) WHERE o.order_id IS NULL;
```

**Expected output**

| customer_name |
|---|
| Imran Khan |

**Step by step**

1. Anti-join.

**Alternative solution**

```sql
SELECT customer_name FROM customers c WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.customer_id=c.customer_id);
```

## Problem 63: Find products never sold.

**Difficulty:** Intermediate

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
SELECT p.product_name FROM products p LEFT JOIN order_items i USING(product_id) WHERE i.order_item_id IS NULL;
```

**Expected output**

| product_name |
|---|
| Monitor |

**Step by step**

1. Anti-join products to items.

## Problem 64: List students with course names and marks.

**Difficulty:** Intermediate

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
SELECT s.student_name, c.course_name, e.marks FROM enrollments e JOIN students s USING(student_id) JOIN courses c USING(course_id) ORDER BY s.student_id, c.course_id;
```

**Expected output**

| student_name | course_name | marks |
|---|---|---|
| Aarav | SQL Fundamentals | 88 |
| Aarav | Python Programming | 76 |
| Bhavya | SQL Fundamentals | 95 |
| Bhavya | Statistics | 82 |
| Charan | SQL Fundamentals | 67 |
| Charan | Python Programming | 91 |
| Charan | Statistics | 74 |
| Deepika | SQL Fundamentals | 88 |
| Deepika | Python Programming | 85 |
| Eshan | Python Programming | NULL |
| Eshan | Statistics | 45 |
| Fathima | SQL Fundamentals | 72 |

**Step by step**

1. Join three tables.

## Problem 65: Find students not enrolled anywhere.

**Difficulty:** Intermediate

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
SELECT s.student_name FROM students s LEFT JOIN enrollments e USING(student_id) WHERE e.enrollment_id IS NULL;
```

**Expected output**

| student_name |
|---|
| Gokul |

**Step by step**

1. Anti-join.

## Problem 66: Calculate the total of every order.

**Difficulty:** Intermediate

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
SELECT order_id, SUM(quantity*unit_price) AS order_total FROM order_items GROUP BY order_id ORDER BY order_id;
```

**Expected output**

| order_id | order_total |
|---|---|
| 1001 | 56200.00 |
| 1002 | 30000.00 |
| 1003 | 5500.00 |
| 1004 | 6000.00 |
| 1005 | 12000.00 |
| 1006 | 108000.00 |
| 1007 | 10100.00 |
| 1008 | 39000.00 |
| 1009 | 55000.00 |
| 1010 | 7500.00 |
| 1011 | 9300.00 |
| 1012 | 2800.00 |

**Step by step**

1. Multiply per line.
2. Sum per order.

## Problem 67: Show payroll by department name.

**Difficulty:** Intermediate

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
SELECT d.department_name, SUM(e.salary) AS payroll FROM departments d JOIN employees e USING(department_id) GROUP BY d.department_id, d.department_name ORDER BY payroll DESC;
```

**Expected output**

| department_name | payroll |
|---|---|
| Engineering | 368000.00 |
| Data Analytics | 207000.00 |
| Sales | 200000.00 |
| Human Resources | 60000.00 |

**Step by step**

1. Join.
2. Group.
3. Sum.

## Problem 68: Show delivered revenue per customer.

**Difficulty:** Intermediate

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
SELECT c.customer_name, SUM(i.quantity*i.unit_price) AS revenue FROM customers c JOIN orders o USING(customer_id) JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY c.customer_id, c.customer_name ORDER BY revenue DESC, c.customer_name;
```

**Expected output**

| customer_name | revenue |
|---|---|
| Esha Retail | 117300.00 |
| Asha Traders | 117200.00 |
| Bharat Stores | 40100.00 |
| Ganesh Rao | 39000.00 |
| Chitra Mart | 5500.00 |

**Step by step**

1. Join.
2. Filter delivered.
3. Group by customer.

## Problem 69: Show average marks per student.

**Difficulty:** Intermediate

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
SELECT s.student_name, ROUND(AVG(e.marks),2) AS average_marks FROM students s JOIN enrollments e USING(student_id) GROUP BY s.student_id, s.student_name ORDER BY average_marks DESC, s.student_name;
```

**Expected output**

| student_name | average_marks |
|---|---|
| Bhavya | 88.50 |
| Deepika | 86.50 |
| Aarav | 82.00 |
| Charan | 77.33 |
| Fathima | 72.00 |
| Eshan | 45.00 |

**Step by step**

1. Join.
2. Group.
3. Average.

## Problem 70: Count distinct customers per product category.

**Difficulty:** Intermediate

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
SELECT p.category, COUNT(DISTINCT o.customer_id) AS buyers FROM products p JOIN order_items i USING(product_id) JOIN orders o USING(order_id) GROUP BY p.category ORDER BY p.category;
```

**Expected output**

| category | buyers |
|---|---|
| Electronics | 3 |
| Furniture | 4 |
| Stationery | 2 |

**Step by step**

1. Join.
2. Count unique customers.

## Problem 71: Find departments with more than two employees.

**Difficulty:** Intermediate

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
SELECT department_id, COUNT(*) AS n FROM employees GROUP BY department_id HAVING COUNT(*) > 2 ORDER BY department_id;
```

**Expected output**

| department_id | n |
|---|---|
| 1 | 4 |
| 2 | 3 |
| 3 | 3 |

**Step by step**

1. Group.
2. Filter groups.

## Problem 72: Find departments with average salary above 70000.

**Difficulty:** Intermediate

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
SELECT department_id, ROUND(AVG(salary),2) AS average_salary FROM employees GROUP BY department_id HAVING AVG(salary) > 70000 ORDER BY department_id;
```

**Expected output**

| department_id | average_salary |
|---|---|
| 1 | 92000.00 |

**Step by step**

1. Group.
2. Average.
3. Filter with HAVING.

## Problem 73: Find customers with at least two delivered orders.

**Difficulty:** Intermediate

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
SELECT customer_id, COUNT(*) AS delivered_orders FROM orders WHERE status='Delivered' GROUP BY customer_id HAVING COUNT(*) >= 2 ORDER BY customer_id;
```

**Expected output**

| customer_id | delivered_orders |
|---|---|
| 1 | 3 |
| 2 | 2 |
| 5 | 2 |

**Step by step**

1. Filter rows.
2. Group.
3. Filter groups.

## Problem 74: Find orders whose total exceeds 20000.

**Difficulty:** Intermediate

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
SELECT order_id, SUM(quantity*unit_price) AS total FROM order_items GROUP BY order_id HAVING total > 20000 ORDER BY total DESC, order_id;
```

**Expected output**

| order_id | total |
|---|---|
| 1006 | 108000.00 |
| 1001 | 56200.00 |
| 1009 | 55000.00 |
| 1008 | 39000.00 |
| 1002 | 30000.00 |

**Step by step**

1. Sum per order.
2. Keep large totals.

## Problem 75: Find courses with more than two students.

**Difficulty:** Intermediate

**Table structure**

- `courses`(course_id int PK, course_name varchar(50), credits int)
- `enrollments`(enrollment_id int PK, student_id int, course_id int, marks int)

**Sample records** (first 3 rows)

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
SELECT c.course_name, COUNT(*) AS n FROM courses c JOIN enrollments e USING(course_id) GROUP BY c.course_id, c.course_name HAVING COUNT(*) > 2 ORDER BY n DESC, c.course_name;
```

**Expected output**

| course_name | n |
|---|---|
| SQL Fundamentals | 5 |
| Python Programming | 4 |
| Statistics | 3 |

**Step by step**

1. Join.
2. Group.
3. HAVING.

## Problem 76: Find employees earning above the company average.

**Difficulty:** Intermediate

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
SELECT employee_name, salary FROM employees WHERE salary > (SELECT AVG(salary) FROM employees) ORDER BY salary DESC, employee_id;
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

1. Compute the average.
2. Compare each row.

## Problem 77: Find the second-highest salary.

**Difficulty:** Intermediate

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
SELECT MAX(salary) AS second_highest FROM employees WHERE salary < (SELECT MAX(salary) FROM employees);
```

**Expected output**

| second_highest |
|---|
| 90000.00 |

**Step by step**

1. Find the maximum.
2. Take the maximum below it.

**Alternative solution**

```sql
SELECT DISTINCT salary AS second_highest FROM employees ORDER BY salary DESC LIMIT 1 OFFSET 1;
```

## Problem 78: Find the third-highest salary.

**Difficulty:** Intermediate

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
SELECT DISTINCT salary AS third_highest FROM employees ORDER BY salary DESC LIMIT 1 OFFSET 2;
```

**Expected output**

| third_highest |
|---|
| 85000.00 |

**Step by step**

1. Distinct salaries.
2. Sort.
3. Skip two.

## Problem 79: Find the most expensive product.

**Difficulty:** Intermediate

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
SELECT product_name, price FROM products WHERE price = (SELECT MAX(price) FROM products);
```

**Expected output**

| product_name | price |
|---|---|
| Laptop | 55000.00 |

**Step by step**

1. Subquery returns the maximum.
2. Match it.

## Problem 80: Find employees working in Mumbai-based departments.

**Difficulty:** Intermediate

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
SELECT employee_name FROM employees WHERE department_id IN (SELECT department_id FROM departments WHERE location='Mumbai') ORDER BY employee_id;
```

**Expected output**

| employee_name |
|---|
| Vikram Singh |
| Sneha Iyer |
| Farhan Ali |

**Step by step**

1. Find department ids.
2. Match with IN.

**Alternative solution**

```sql
SELECT e.employee_name FROM employees e JOIN departments d USING(department_id) WHERE d.location='Mumbai' ORDER BY e.employee_id;
```

## Problem 81: Find students who scored above the average mark in any course.

**Difficulty:** Intermediate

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
SELECT DISTINCT s.student_name FROM students s JOIN enrollments e USING(student_id) WHERE e.marks > (SELECT AVG(marks) FROM enrollments) ORDER BY s.student_name;
```

**Expected output**

| student_name |
|---|
| Aarav |
| Bhavya |
| Charan |
| Deepika |

**Step by step**

1. Average all marks.
2. Keep higher ones.

## Problem 82: Find customers who bought Electronics.

**Difficulty:** Intermediate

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
SELECT customer_name FROM customers WHERE customer_id IN (SELECT o.customer_id FROM orders o JOIN order_items i USING(order_id) JOIN products p USING(product_id) WHERE p.category='Electronics') ORDER BY customer_id;
```

**Expected output**

| customer_name |
|---|
| Asha Traders |
| Bharat Stores |
| Esha Retail |

**Step by step**

1. Find buying customer ids.
2. Match.

## Problem 83: Find products cheaper than the average of their catalogue.

**Difficulty:** Intermediate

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
SELECT product_name, price FROM products WHERE price < (SELECT AVG(price) FROM products) ORDER BY price;
```

**Expected output**

| product_name | price |
|---|---|
| Notebook | 80.00 |
| Pen Pack | 150.00 |
| Mouse | 600.00 |
| Keyboard | 1200.00 |
| Office Chair | 7500.00 |

**Step by step**

1. Compare with the overall average.

## Problem 84: Find the customer who placed the first order.

**Difficulty:** Intermediate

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
SELECT c.customer_name, o.order_date FROM customers c JOIN orders o USING(customer_id) WHERE o.order_date = (SELECT MIN(order_date) FROM orders);
```

**Expected output**

| customer_name | order_date |
|---|---|
| Asha Traders | 2025-01-12 |

**Step by step**

1. Find earliest date.
2. Join.

## Problem 85: Label employees by salary band.

**Difficulty:** Intermediate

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
SELECT employee_name, CASE WHEN salary>=85000 THEN 'A' WHEN salary>=65000 THEN 'B' ELSE 'C' END AS band FROM employees ORDER BY employee_id;
```

**Expected output**

| employee_name | band |
|---|---|
| Anita Rao | A |
| Rahul Sharma | A |
| Kamal Basha | B |
| Priya Nair | B |
| Vikram Singh | A |
| Sneha Iyer | C |
| Arjun Reddy | A |
| Meera Das | C |
| Farhan Ali | C |
| Divya Menon | B |
| Suresh Kumar | B |
| Neha Gupta | C |

**Step by step**

1. Test conditions from high to low.

## Problem 86: Grade each enrollment.

**Difficulty:** Intermediate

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
SELECT enrollment_id, CASE WHEN marks IS NULL THEN 'Pending' WHEN marks>=85 THEN 'Distinction' WHEN marks>=50 THEN 'Pass' ELSE 'Fail' END AS result FROM enrollments ORDER BY enrollment_id;
```

**Expected output**

| enrollment_id | result |
|---|---|
| 1 | Distinction |
| 2 | Pass |
| 3 | Distinction |
| 4 | Pass |
| 5 | Pass |
| 6 | Distinction |
| 7 | Pass |
| 8 | Distinction |
| 9 | Distinction |
| 10 | Fail |
| 11 | Pending |
| 12 | Pass |

**Step by step**

1. Handle NULL first.
2. Then ranges.

## Problem 87: Count orders by status in one row.

**Difficulty:** Intermediate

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
SELECT SUM(status='Delivered') AS delivered, SUM(status='Pending') AS pending, SUM(status='Cancelled') AS cancelled FROM orders;
```

**Expected output**

| delivered | pending | cancelled |
|---|---|---|
| 9 | 2 | 1 |

**Step by step**

1. Each condition gives 1 or 0.
2. Sum.

**Alternative solution**

```sql
SELECT SUM(CASE WHEN status='Delivered' THEN 1 ELSE 0 END) AS delivered, SUM(CASE WHEN status='Pending' THEN 1 ELSE 0 END) AS pending, SUM(CASE WHEN status='Cancelled' THEN 1 ELSE 0 END) AS cancelled FROM orders;
```

## Problem 88: Show stock status per product.

**Difficulty:** Intermediate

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
SELECT product_name, CASE WHEN stock=0 THEN 'Out' WHEN stock<20 THEN 'Low' ELSE 'OK' END AS stock_status FROM products ORDER BY product_id;
```

**Expected output**

| product_name | stock_status |
|---|---|
| Laptop | Low |
| Mouse | OK |
| Keyboard | OK |
| Office Chair | OK |
| Desk | Low |
| Notebook | OK |
| Pen Pack | Out |
| Monitor | OK |

**Step by step**

1. Classify by stock level.

## Problem 89: Count passes and fails per course.

**Difficulty:** Intermediate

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
SELECT course_id, SUM(CASE WHEN marks>=50 THEN 1 ELSE 0 END) AS passed, SUM(CASE WHEN marks<50 THEN 1 ELSE 0 END) AS failed FROM enrollments GROUP BY course_id ORDER BY course_id;
```

**Expected output**

| course_id | passed | failed |
|---|---|---|
| 1 | 5 | 0 |
| 2 | 3 | 0 |
| 3 | 2 | 1 |

**Step by step**

1. Group.
2. Conditional sums.
3. NULL marks count in neither.

## Problem 90: Order statuses with Pending first, then others.

**Difficulty:** Intermediate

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
SELECT order_id, status FROM orders ORDER BY CASE status WHEN 'Pending' THEN 1 WHEN 'Cancelled' THEN 2 ELSE 3 END, order_id;
```

**Expected output**

| order_id | status |
|---|---|
| 1010 | Pending |
| 1012 | Pending |
| 1005 | Cancelled |
| 1001 | Delivered |
| 1002 | Delivered |
| 1003 | Delivered |
| 1004 | Delivered |
| 1006 | Delivered |
| 1007 | Delivered |
| 1008 | Delivered |
| 1009 | Delivered |
| 1011 | Delivered |

**Step by step**

1. Map status to a sort number.

## Problem 91: Find salaries that occur more than once.

**Difficulty:** Intermediate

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
SELECT salary, COUNT(*) AS occurrences FROM employees GROUP BY salary HAVING COUNT(*)>1 ORDER BY salary;
```

**Expected output**

| salary | occurrences |
|---|---|
| 55000.00 | 2 |
| 85000.00 | 2 |

**Step by step**

1. Group by salary.
2. Keep repeats.

## Problem 92: List employees who share a salary.

**Difficulty:** Intermediate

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
SELECT DISTINCT a.employee_name, a.salary FROM employees a JOIN employees b ON b.salary=a.salary AND b.employee_id<>a.employee_id ORDER BY a.salary, a.employee_name;
```

**Expected output**

| employee_name | salary |
|---|---|
| Farhan Ali | 55000.00 |
| Sneha Iyer | 55000.00 |
| Arjun Reddy | 85000.00 |
| Rahul Sharma | 85000.00 |

**Step by step**

1. Self join on salary.
2. Exclude self.

## Problem 93: Find cities shared by several customers.

**Difficulty:** Intermediate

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
SELECT city, COUNT(*) AS n FROM customers GROUP BY city HAVING COUNT(*)>1 ORDER BY city;
```

**Expected output**

| city | n |
|---|---|
| Bengaluru | 2 |
| Chennai | 2 |

**Step by step**

1. Group.
2. HAVING.

## Problem 94: Find duplicate names in a combined list of employee and customer cities.

**Difficulty:** Intermediate

**Table structure**

- `employees`(employee_id int PK, employee_name varchar(50), email varchar(80), department_id int, manager_id int, salary decimal(10,2), hire_date date, city varchar(50))
- `customers`(customer_id int PK, customer_name varchar(50), email varchar(80), city varchar(50), signup_date date)

**Sample records** (first 3 rows)

`employees`

| employee_id | employee_name | email | department_id | manager_id | salary | hire_date | city |
|---|---|---|---|---|---|---|---|
| 1 | Anita Rao | anita@example.com | 1 | NULL | 120000.00 | 2019-03-15 | Bengaluru |
| 2 | Rahul Sharma | rahul@example.com | 1 | 1 | 85000.00 | 2021-07-01 | Bengaluru |
| 3 | Kamal Basha | kamal@example.com | 2 | 1 | 70000.00 | 2023-01-10 | Anantapur |

`customers`

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |

**Query**

```sql
SELECT city, COUNT(*) AS n FROM (SELECT city FROM employees WHERE city IS NOT NULL UNION ALL SELECT city FROM customers) t GROUP BY city HAVING COUNT(*)>2 ORDER BY n DESC, city;
```

**Expected output**

| city | n |
|---|---|
| Bengaluru | 5 |
| Chennai | 4 |
| Hyderabad | 3 |
| Mumbai | 3 |

**Step by step**

1. Stack both lists with UNION ALL.
2. Group.
3. Keep frequent.

## Problem 95: Find engineers hired after 2021 earning at least 80000.

**Difficulty:** Intermediate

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
SELECT e.employee_name FROM employees e JOIN departments d USING(department_id) WHERE d.department_name='Engineering' AND e.hire_date>='2022-01-01' AND e.salary>=80000 ORDER BY e.employee_id;
```

**Expected output**

| employee_name |
|---|
| Arjun Reddy |

**Step by step**

1. Join.
2. Apply three conditions.

## Problem 96: Find delivered orders placed in the first quarter of 2025.

**Difficulty:** Intermediate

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
SELECT order_id, order_date FROM orders WHERE status='Delivered' AND order_date>='2025-01-01' AND order_date<'2025-04-01' ORDER BY order_id;
```

**Expected output**

| order_id | order_date |
|---|---|
| 1001 | 2025-01-12 |
| 1002 | 2025-01-25 |
| 1003 | 2025-02-03 |
| 1004 | 2025-02-18 |
| 1006 | 2025-03-15 |

**Step by step**

1. Filter status and date range.

## Problem 97: Find Electronics or Furniture items priced 1000 to 15000 with stock.

**Difficulty:** Intermediate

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
SELECT product_name, price FROM products WHERE category IN ('Electronics','Furniture') AND price BETWEEN 1000 AND 15000 AND stock>0 ORDER BY price;
```

**Expected output**

| product_name | price |
|---|---|
| Keyboard | 1200.00 |
| Office Chair | 7500.00 |
| Desk | 12000.00 |
| Monitor | 14000.00 |

**Step by step**

1. Combine IN, BETWEEN and a stock test.

## Problem 98: Find students from Bengaluru or Anantapur admitted before 2024.

**Difficulty:** Intermediate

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
SELECT student_name, city FROM students WHERE city IN ('Bengaluru','Anantapur') AND admission_date<'2024-01-01' ORDER BY student_id;
```

**Expected output**

| student_name | city |
|---|---|
| Aarav | Bengaluru |
| Bhavya | Anantapur |

**Step by step**

1. City list plus date condition.

## Problem 99: Show monthly order counts.

**Difficulty:** Intermediate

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
SELECT DATE_FORMAT(order_date,'%Y-%m') AS month_key, COUNT(*) AS n FROM orders GROUP BY month_key ORDER BY month_key;
```

**Expected output**

| month_key | n |
|---|---|
| 2025-01 | 2 |
| 2025-02 | 2 |
| 2025-03 | 2 |
| 2025-04 | 2 |
| 2025-05 | 2 |
| 2025-06 | 2 |

**Step by step**

1. Format month.
2. Group.
3. Count.

## Problem 100: Show the best-selling product by units.

**Difficulty:** Intermediate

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
SELECT p.product_name, SUM(i.quantity) AS units FROM products p JOIN order_items i USING(product_id) JOIN orders o USING(order_id) WHERE o.status='Delivered' GROUP BY p.product_id, p.product_name ORDER BY units DESC, p.product_name LIMIT 1;
```

**Expected output**

| product_name | units |
|---|---|
| Notebook | 50 |

**Step by step**

1. Delivered items.
2. Sum units.
3. Top one.

## Problem 101: Find the city with the highest delivered revenue.

**Difficulty:** Intermediate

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
SELECT c.city, SUM(i.quantity*i.unit_price) AS revenue FROM customers c JOIN orders o USING(customer_id) JOIN order_items i USING(order_id) WHERE o.status='Delivered' GROUP BY c.city ORDER BY revenue DESC LIMIT 1;
```

**Expected output**

| city | revenue |
|---|---|
| Bengaluru | 234500.00 |

**Step by step**

1. Join.
2. Group by city.
3. Top one.

## Problem 102: Show the number of courses and total credits per student.

**Difficulty:** Intermediate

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
SELECT s.student_name, COUNT(c.course_id) AS courses, COALESCE(SUM(c.credits),0) AS credits FROM students s LEFT JOIN enrollments e USING(student_id) LEFT JOIN courses c USING(course_id) GROUP BY s.student_id, s.student_name ORDER BY s.student_id;
```

**Expected output**

| student_name | courses | credits |
|---|---|---|
| Aarav | 2 | 7 |
| Bhavya | 2 | 6 |
| Charan | 3 | 10 |
| Deepika | 2 | 7 |
| Eshan | 2 | 7 |
| Fathima | 1 | 3 |
| Gokul | 0 | 0 |

**Step by step**

1. Left joins keep all students.
2. Count and sum.

## Problem 103: Show each manager's team salary total.

**Difficulty:** Intermediate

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
SELECT m.employee_name AS manager, COUNT(*) AS team_size, SUM(e.salary) AS team_salary FROM employees e JOIN employees m ON m.employee_id=e.manager_id GROUP BY m.employee_id, m.employee_name ORDER BY team_salary DESC;
```

**Expected output**

| manager | team_size | team_salary |
|---|---|---|
| Anita Rao | 5 | 355000.00 |
| Rahul Sharma | 2 | 163000.00 |
| Kamal Basha | 2 | 137000.00 |
| Vikram Singh | 2 | 110000.00 |

**Step by step**

1. Self join.
2. Group by manager.

## Problem 104: Show revenue per order status.

**Difficulty:** Intermediate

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
SELECT o.status, SUM(i.quantity*i.unit_price) AS amount FROM orders o JOIN order_items i USING(order_id) GROUP BY o.status ORDER BY o.status;
```

**Expected output**

| status | amount |
|---|---|
| Cancelled | 12000.00 |
| Delivered | 319100.00 |
| Pending | 10300.00 |

**Step by step**

1. Join items.
2. Group by status.

## Problem 105: Find orders with more than one product line.

**Difficulty:** Intermediate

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
SELECT order_id, COUNT(*) AS line_count FROM order_items GROUP BY order_id HAVING COUNT(*)>1 ORDER BY order_id;
```

**Expected output**

| order_id | line_count |
|---|---|
| 1001 | 2 |
| 1003 | 2 |
| 1007 | 2 |
| 1008 | 2 |
| 1011 | 2 |

**Step by step**

1. Count lines per order.
2. Keep more than one.
