# Table reference

## departments

| department_id | department_name | location |
|---|---|---|
| 1 | Engineering | Bengaluru |
| 2 | Data Analytics | Hyderabad |
| 3 | Sales | Mumbai |
| 4 | Human Resources | Chennai |
| 5 | Legal | Delhi |

## employees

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

## customers

| customer_id | customer_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Asha Traders | asha@example.com | Bengaluru | 2024-11-02 |
| 2 | Bharat Stores | bharat@example.com | Mumbai | 2024-12-15 |
| 3 | Chitra Mart | NULL | Chennai | 2025-01-05 |
| 4 | Deepak Jain | deepak@example.com | Delhi | 2025-01-20 |
| 5 | Esha Retail | esha@example.com | Bengaluru | 2025-02-11 |
| 6 | Ganesh Rao | ganesh@example.com | Hyderabad | 2025-03-03 |
| 7 | Harini S | NULL | Chennai | 2025-03-28 |
| 8 | Imran Khan | imran@example.com | Pune | 2025-04-10 |

## products

| product_id | product_name | category | price | stock |
|---|---|---|---|---|
| 101 | Laptop | Electronics | 55000.00 | 15 |
| 102 | Mouse | Electronics | 600.00 | 200 |
| 103 | Keyboard | Electronics | 1200.00 | 120 |
| 104 | Office Chair | Furniture | 7500.00 | 30 |
| 105 | Desk | Furniture | 12000.00 | 10 |
| 106 | Notebook | Stationery | 80.00 | 500 |
| 107 | Pen Pack | Stationery | 150.00 | 0 |
| 108 | Monitor | Electronics | 14000.00 | 25 |

## orders

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-01-12 | Delivered |
| 1002 | 2 | 2025-01-25 | Delivered |
| 1003 | 3 | 2025-02-03 | Delivered |
| 1004 | 1 | 2025-02-18 | Delivered |
| 1005 | 4 | 2025-03-07 | Cancelled |
| 1006 | 5 | 2025-03-15 | Delivered |
| 1007 | 2 | 2025-04-02 | Delivered |
| 1008 | 6 | 2025-04-22 | Delivered |
| 1009 | 1 | 2025-05-09 | Delivered |
| 1010 | 7 | 2025-05-30 | Pending |
| 1011 | 5 | 2025-06-14 | Delivered |
| 1012 | 3 | 2025-06-27 | Pending |

## order_items

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 55000.00 |
| 2 | 1001 | 102 | 2 | 600.00 |
| 3 | 1002 | 104 | 4 | 7500.00 |
| 4 | 1003 | 106 | 50 | 80.00 |
| 5 | 1003 | 107 | 10 | 150.00 |
| 6 | 1004 | 103 | 5 | 1200.00 |
| 7 | 1005 | 105 | 1 | 12000.00 |
| 8 | 1006 | 101 | 2 | 54000.00 |
| 9 | 1007 | 102 | 10 | 550.00 |
| 10 | 1007 | 103 | 4 | 1150.00 |
| 11 | 1008 | 105 | 2 | 12000.00 |
| 12 | 1008 | 104 | 2 | 7500.00 |
| 13 | 1009 | 101 | 1 | 55000.00 |
| 14 | 1010 | 106 | 100 | 75.00 |
| 15 | 1011 | 104 | 1 | 7500.00 |
| 16 | 1011 | 102 | 3 | 600.00 |
| 17 | 1012 | 107 | 20 | 140.00 |

## students

| student_id | student_name | city | age | admission_date |
|---|---|---|---|---|
| 1 | Aarav | Bengaluru | 21 | 2023-08-01 |
| 2 | Bhavya | Anantapur | 20 | 2023-08-01 |
| 3 | Charan | Hyderabad | 22 | 2022-08-01 |
| 4 | Deepika | Chennai | 21 | 2023-08-01 |
| 5 | Eshan | NULL | 23 | 2022-08-01 |
| 6 | Fathima | Bengaluru | 20 | 2024-08-01 |
| 7 | Gokul | Anantapur | 19 | 2024-08-01 |

## courses

| course_id | course_name | credits |
|---|---|---|
| 1 | SQL Fundamentals | 3 |
| 2 | Python Programming | 4 |
| 3 | Statistics | 3 |
| 4 | Machine Learning | 4 |

## enrollments

| enrollment_id | student_id | course_id | marks |
|---|---|---|---|
| 1 | 1 | 1 | 88 |
| 2 | 1 | 2 | 76 |
| 3 | 2 | 1 | 95 |
| 4 | 2 | 3 | 82 |
| 5 | 3 | 1 | 67 |
| 6 | 3 | 2 | 91 |
| 7 | 3 | 3 | 74 |
| 8 | 4 | 2 | 85 |
| 9 | 4 | 1 | 88 |
| 10 | 5 | 3 | 45 |
| 11 | 5 | 2 | NULL |
| 12 | 6 | 1 | 72 |
