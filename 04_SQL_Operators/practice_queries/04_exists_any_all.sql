-- Practice: EXISTS, NOT EXISTS, ANY, ALL  (04_SQL_Operators)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Employees who have at least one report.
-- Solution:
SELECT m.employee_name FROM employees m WHERE EXISTS (SELECT 1 FROM employees e WHERE e.manager_id=m.employee_id) ORDER BY m.employee_id;
-- Result:
-- employee_name
-- -------------
-- Anita Rao
-- Rahul Sharma
-- Kamal Basha
-- Vikram Singh

-- Problem 2: Employees with no reports.
-- Solution:
SELECT m.employee_name FROM employees m WHERE NOT EXISTS (SELECT 1 FROM employees e WHERE e.manager_id=m.employee_id) ORDER BY m.employee_id;
-- Result:
-- employee_name
-- -------------
-- Priya Nair
-- Sneha Iyer
-- Arjun Reddy
-- Meera Das
-- Farhan Ali
-- Divya Menon
-- Suresh Kumar
-- Neha Gupta

-- Problem 3: Salary below all department 1 salaries.
-- Solution:
SELECT employee_name FROM employees WHERE salary < ALL (SELECT salary FROM employees WHERE department_id=1) ORDER BY employee_id;
-- Result:
-- employee_name
-- -------------
-- Kamal Basha
-- Priya Nair
-- Sneha Iyer
-- Meera Das
-- Farhan Ali
-- Divya Menon
-- Neha Gupta

-- Problem 4: Customers who have ordered.
-- Solution:
SELECT customer_name FROM customers c WHERE EXISTS (SELECT 1 FROM orders o WHERE o.customer_id=c.customer_id) ORDER BY customer_id;
-- Result:
-- customer_name
-- -------------
-- Asha Traders
-- Bharat Stores
-- Chitra Mart
-- Deepak Jain
-- Esha Retail
-- Ganesh Rao
-- Harini S

-- Problem 5: Products never ordered.
-- Solution:
SELECT product_name FROM products p WHERE NOT EXISTS (SELECT 1 FROM order_items i WHERE i.product_id=p.product_id);
-- Result:
-- product_name
-- ------------
-- Monitor
