-- ==================================================
-- Project: Employee Database Management
-- Creates database proj_employee, tables, constraints and sample data
-- ==================================================
CREATE DATABASE IF NOT EXISTS proj_employee;
USE proj_employee;
DROP TABLE IF EXISTS salaries, employees, jobs, departments;
CREATE TABLE departments (department_id INT PRIMARY KEY, department_name VARCHAR(50) NOT NULL UNIQUE);
CREATE TABLE jobs (job_id INT PRIMARY KEY, job_title VARCHAR(50) NOT NULL UNIQUE, min_salary INT NOT NULL, max_salary INT NOT NULL, CHECK (min_salary < max_salary));
CREATE TABLE employees (employee_id INT PRIMARY KEY, employee_name VARCHAR(50) NOT NULL, department_id INT NOT NULL, job_id INT NOT NULL, hire_date DATE NOT NULL,
  FOREIGN KEY (department_id) REFERENCES departments(department_id), FOREIGN KEY (job_id) REFERENCES jobs(job_id));
-- Salary history: one row per employee per effective date
CREATE TABLE salaries (employee_id INT NOT NULL, from_date DATE NOT NULL, amount INT NOT NULL CHECK (amount > 0),
  PRIMARY KEY (employee_id, from_date), FOREIGN KEY (employee_id) REFERENCES employees(employee_id));
INSERT INTO departments VALUES (1,'Engineering'),(2,'Analytics'),(3,'Sales'),(4,'Support');
INSERT INTO jobs VALUES (1,'Software Engineer',50000,140000),(2,'Data Analyst',40000,100000),(3,'Sales Executive',30000,90000),(4,'Support Associate',25000,60000),(5,'Engineering Manager',100000,200000);
INSERT INTO employees VALUES (101,'Nisha',1,5,'2018-04-02'),(102,'Omar',1,1,'2021-06-14'),(103,'Pooja',1,1,'2023-02-01'),(104,'Qasim',2,2,'2022-09-19'),(105,'Ritu',2,2,'2023-07-10'),
(106,'Sameer',3,3,'2020-01-06'),(107,'Tanvi',3,3,'2023-11-27'),(108,'Uday',4,4,'2022-03-15'),(109,'Varsha',4,4,'2024-05-20'),(110,'Wasim',1,1,'2024-08-05');
INSERT INTO salaries VALUES (101,'2018-04-02',130000),(101,'2024-04-01',165000),(102,'2021-06-14',80000),(102,'2024-04-01',98000),(103,'2023-02-01',72000),
(104,'2022-09-19',60000),(104,'2024-04-01',70000),(105,'2023-07-10',55000),(106,'2020-01-06',48000),(106,'2024-04-01',64000),(107,'2023-11-27',42000),
(108,'2022-03-15',35000),(109,'2024-05-20',32000),(110,'2024-08-05',68000);
-- Current salary = latest row per employee
CREATE OR REPLACE VIEW current_salaries AS
SELECT employee_id, amount FROM salaries s WHERE from_date = (SELECT MAX(from_date) FROM salaries x WHERE x.employee_id = s.employee_id);
