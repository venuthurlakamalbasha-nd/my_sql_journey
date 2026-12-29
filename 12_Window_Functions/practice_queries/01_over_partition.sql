-- Practice: OVER(), PARTITION BY and ORDER BY  (12_Window_Functions)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Show each salary with the company maximum.
-- Solution:
SELECT employee_name, salary, MAX(salary) OVER() AS max_salary FROM employees ORDER BY employee_id;
-- Result:
-- employee_name | salary    | max_salary
-- --------------+-----------+-----------
-- Anita Rao     | 120000.00 | 120000.00
-- Rahul Sharma  | 85000.00  | 120000.00
-- Kamal Basha   | 70000.00  | 120000.00
-- Priya Nair    | 65000.00  | 120000.00
-- Vikram Singh  | 90000.00  | 120000.00
-- Sneha Iyer    | 55000.00  | 120000.00
-- Arjun Reddy   | 85000.00  | 120000.00
-- Meera Das     | 60000.00  | 120000.00
-- Farhan Ali    | 55000.00  | 120000.00
-- Divya Menon   | 72000.00  | 120000.00
-- Suresh Kumar  | 78000.00  | 120000.00
-- Neha Gupta    | 50000.00  | 120000.00

-- Problem 2: Each salary's difference from department average.
-- Solution:
SELECT employee_name, ROUND(salary-AVG(salary) OVER(PARTITION BY department_id),2) AS diff FROM employees ORDER BY employee_id;
-- Result:
-- employee_name | diff
-- --------------+----------
-- Anita Rao     | 28000.00
-- Rahul Sharma  | -7000.00
-- Kamal Basha   | 1000.00
-- Priya Nair    | -4000.00
-- Vikram Singh  | 23333.33
-- Sneha Iyer    | -11666.67
-- Arjun Reddy   | -7000.00
-- Meera Das     | 0.00
-- Farhan Ali    | -11666.67
-- Divya Menon   | 3000.00
-- Suresh Kumar  | -14000.00
-- Neha Gupta    | 0.00

-- Problem 3: Headcount per department on every row.
-- Solution:
SELECT employee_name, COUNT(*) OVER(PARTITION BY department_id) AS n FROM employees ORDER BY employee_id;
-- Result:
-- employee_name | n
-- --------------+--
-- Anita Rao     | 4
-- Rahul Sharma  | 4
-- Kamal Basha   | 3
-- Priya Nair    | 3
-- Vikram Singh  | 3
-- Sneha Iyer    | 3
-- Arjun Reddy   | 4
-- Meera Das     | 1
-- Farhan Ali    | 3
-- Divya Menon   | 3
-- Suresh Kumar  | 4
-- Neha Gupta    | 1

-- Problem 4: Percent of total payroll.
-- Solution:
SELECT employee_name, ROUND(100*salary/SUM(salary) OVER(),2) AS pct FROM employees ORDER BY pct DESC, employee_id;
-- Result:
-- employee_name | pct
-- --------------+------
-- Anita Rao     | 13.56
-- Vikram Singh  | 10.17
-- Rahul Sharma  | 9.60
-- Arjun Reddy   | 9.60
-- Suresh Kumar  | 8.81
-- Divya Menon   | 8.14
-- Kamal Basha   | 7.91
-- Priya Nair    | 7.34
-- Meera Das     | 6.78
-- Sneha Iyer    | 6.21
-- Farhan Ali    | 6.21
-- Neha Gupta    | 5.65

-- Problem 5: Department minimum beside each employee.
-- Solution:
SELECT employee_name, MIN(salary) OVER(PARTITION BY department_id) AS dept_min FROM employees ORDER BY employee_id;
-- Result:
-- employee_name | dept_min
-- --------------+---------
-- Anita Rao     | 78000.00
-- Rahul Sharma  | 78000.00
-- Kamal Basha   | 65000.00
-- Priya Nair    | 65000.00
-- Vikram Singh  | 55000.00
-- Sneha Iyer    | 55000.00
-- Arjun Reddy   | 78000.00
-- Meera Das     | 60000.00
-- Farhan Ali    | 55000.00
-- Divya Menon   | 65000.00
-- Suresh Kumar  | 78000.00
-- Neha Gupta    | 50000.00
