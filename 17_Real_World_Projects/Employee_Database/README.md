# Employee Database Management

## Introduction and business problem
HR needs one reliable view of who works where, what they earn and how pay has changed.

## How to run
1. Run [01_schema_and_data.sql](01_schema_and_data.sql) (creates the `proj_employee` database).
2. Run [02_analysis_queries.sql](02_analysis_queries.sql).

## Design note
Keeping salary as **history** (one row per effective date) instead of overwriting it preserves past values. The view `current_salaries` picks the latest row.

## ER diagram
```mermaid
erDiagram
    departments ||--o{ employees : employs
    jobs ||--o{ employees : "held by"
    employees ||--|{ salaries : "paid as"
```

## Database schema
**departments**

| column | type | key | nullable |
|---|---|---|---|
| department_id | int | PRI | NO |
| department_name | varchar(50) | UNI | NO |

**employees**

| column | type | key | nullable |
|---|---|---|---|
| employee_id | int | PRI | NO |
| employee_name | varchar(50) |  | NO |
| department_id | int | MUL | NO |
| job_id | int | MUL | NO |
| hire_date | date |  | NO |

**jobs**

| column | type | key | nullable |
|---|---|---|---|
| job_id | int | PRI | NO |
| job_title | varchar(50) | UNI | NO |
| min_salary | int |  | NO |
| max_salary | int |  | NO |

**salaries**

| column | type | key | nullable |
|---|---|---|---|
| employee_id | int | PRI | NO |
| from_date | date | PRI | NO |
| amount | int |  | NO |

## CREATE TABLE statements
The INSERT statements are in [01_schema_and_data.sql](01_schema_and_data.sql).

```sql
CREATE TABLE departments (department_id INT PRIMARY KEY, department_name VARCHAR(50) NOT NULL UNIQUE);

CREATE TABLE jobs (job_id INT PRIMARY KEY, job_title VARCHAR(50) NOT NULL UNIQUE, min_salary INT NOT NULL, max_salary INT NOT NULL, CHECK (min_salary < max_salary));

CREATE TABLE employees (employee_id INT PRIMARY KEY, employee_name VARCHAR(50) NOT NULL, department_id INT NOT NULL, job_id INT NOT NULL, hire_date DATE NOT NULL,
  FOREIGN KEY (department_id) REFERENCES departments(department_id), FOREIGN KEY (job_id) REFERENCES jobs(job_id));

CREATE TABLE salaries (employee_id INT NOT NULL, from_date DATE NOT NULL, amount INT NOT NULL CHECK (amount > 0),
  PRIMARY KEY (employee_id, from_date), FOREIGN KEY (employee_id) REFERENCES employees(employee_id));

CREATE OR REPLACE VIEW current_salaries AS
SELECT employee_id, amount FROM salaries s WHERE from_date = (SELECT MAX(from_date) FROM salaries x WHERE x.employee_id = s.employee_id);
```

## Sample data
**departments**

| department_id | department_name |
|---|---|
| 1 | Engineering |
| 2 | Analytics |
| 3 | Sales |
| 4 | Support |

**employees**

| employee_id | employee_name | department_id | job_id | hire_date |
|---|---|---|---|---|
| 101 | Nisha | 1 | 5 | 2018-04-02 |
| 102 | Omar | 1 | 1 | 2021-06-14 |
| 103 | Pooja | 1 | 1 | 2023-02-01 |
| 104 | Qasim | 2 | 2 | 2022-09-19 |
| 105 | Ritu | 2 | 2 | 2023-07-10 |
| 106 | Sameer | 3 | 3 | 2020-01-06 |
| 107 | Tanvi | 3 | 3 | 2023-11-27 |
| 108 | Uday | 4 | 4 | 2022-03-15 |
| 109 | Varsha | 4 | 4 | 2024-05-20 |
| 110 | Wasim | 1 | 1 | 2024-08-05 |

**jobs**

| job_id | job_title | min_salary | max_salary |
|---|---|---|---|
| 1 | Software Engineer | 50000 | 140000 |
| 2 | Data Analyst | 40000 | 100000 |
| 3 | Sales Executive | 30000 | 90000 |
| 4 | Support Associate | 25000 | 60000 |
| 5 | Engineering Manager | 100000 | 200000 |

**salaries**

| employee_id | from_date | amount |
|---|---|---|
| 101 | 2018-04-02 | 130000 |
| 101 | 2024-04-01 | 165000 |
| 102 | 2021-06-14 | 80000 |
| 102 | 2024-04-01 | 98000 |
| 103 | 2023-02-01 | 72000 |
| 104 | 2022-09-19 | 60000 |
| 104 | 2024-04-01 | 70000 |
| 105 | 2023-07-10 | 55000 |
| 106 | 2020-01-06 | 48000 |
| 106 | 2024-04-01 | 64000 |
| 107 | 2023-11-27 | 42000 |
| 108 | 2022-03-15 | 35000 |

*14 rows in total; first 12 shown.*

## Queries, outputs and explanations
### 1. Employee information

```sql
SELECT e.employee_id, e.employee_name, d.department_name, j.job_title, c.amount AS salary FROM employees e JOIN departments d USING(department_id) JOIN jobs j USING(job_id) JOIN current_salaries c USING(employee_id) ORDER BY e.employee_id;
```

| employee_id | employee_name | department_name | job_title | salary |
|---|---|---|---|---|
| 101 | Nisha | Engineering | Engineering Manager | 165000 |
| 102 | Omar | Engineering | Software Engineer | 98000 |
| 103 | Pooja | Engineering | Software Engineer | 72000 |
| 104 | Qasim | Analytics | Data Analyst | 70000 |
| 105 | Ritu | Analytics | Data Analyst | 55000 |
| 106 | Sameer | Sales | Sales Executive | 64000 |
| 107 | Tanvi | Sales | Sales Executive | 42000 |
| 108 | Uday | Support | Support Associate | 35000 |
| 109 | Varsha | Support | Support Associate | 32000 |
| 110 | Wasim | Engineering | Software Engineer | 68000 |

Joins four sources to give one readable profile per employee.

### 2. Department-wise employee count

```sql
SELECT d.department_name, COUNT(e.employee_id) AS employees_count FROM departments d LEFT JOIN employees e USING(department_id) GROUP BY d.department_id, d.department_name ORDER BY employees_count DESC, d.department_name;
```

| department_name | employees_count |
|---|---|
| Engineering | 4 |
| Analytics | 2 |
| Sales | 2 |
| Support | 2 |

LEFT JOIN keeps departments even with no staff.

### 3. Highest-paid employee

```sql
SELECT e.employee_name, c.amount AS salary FROM employees e JOIN current_salaries c USING(employee_id) WHERE c.amount = (SELECT MAX(amount) FROM current_salaries);
```

| employee_name | salary |
|---|---|
| Nisha | 165000 |

A subquery finds the maximum and returns all ties.

### 4. Average salary by department

```sql
SELECT d.department_name, ROUND(AVG(c.amount),2) AS average_salary FROM departments d JOIN employees e USING(department_id) JOIN current_salaries c USING(employee_id) GROUP BY d.department_id, d.department_name ORDER BY average_salary DESC;
```

| department_name | average_salary |
|---|---|
| Engineering | 100750.00 |
| Analytics | 62500.00 |
| Sales | 53000.00 |
| Support | 33500.00 |

Averages current salaries only, not history.

### 5. Employees joining in 2023

```sql
SELECT employee_name, hire_date FROM employees WHERE hire_date >= '2023-01-01' AND hire_date < '2024-01-01' ORDER BY hire_date;
```

| employee_name | hire_date |
|---|---|
| Pooja | 2023-02-01 |
| Ritu | 2023-07-10 |
| Tanvi | 2023-11-27 |

A date range keeps the condition index-friendly.

### 6. Salary ranking

```sql
SELECT e.employee_name, c.amount AS salary, DENSE_RANK() OVER (ORDER BY c.amount DESC) AS salary_rank FROM employees e JOIN current_salaries c USING(employee_id) ORDER BY salary_rank, e.employee_name;
```

| employee_name | salary | salary_rank |
|---|---|---|
| Nisha | 165000 | 1 |
| Omar | 98000 | 2 |
| Pooja | 72000 | 3 |
| Qasim | 70000 | 4 |
| Wasim | 68000 | 5 |
| Sameer | 64000 | 6 |
| Ritu | 55000 | 7 |
| Tanvi | 42000 | 8 |
| Uday | 35000 | 9 |
| Varsha | 32000 | 10 |

DENSE_RANK gives ties the same rank without gaps.

### 7. Employees earning above average

```sql
SELECT e.employee_name, c.amount AS salary FROM employees e JOIN current_salaries c USING(employee_id) WHERE c.amount > (SELECT AVG(amount) FROM current_salaries) ORDER BY c.amount DESC;
```

| employee_name | salary |
|---|---|
| Nisha | 165000 |
| Omar | 98000 |
| Pooja | 72000 |

Compares each salary with the company average.

### 8. Latest salary raise per employee

```sql
WITH h AS (SELECT employee_id, from_date, amount, LAG(amount) OVER (PARTITION BY employee_id ORDER BY from_date) AS previous_amount FROM salaries) SELECT e.employee_name, h.previous_amount, h.amount, ROUND(100*(h.amount-h.previous_amount)/h.previous_amount,2) AS raise_pct FROM h JOIN employees e USING(employee_id) WHERE h.previous_amount IS NOT NULL ORDER BY raise_pct DESC;
```

| employee_name | previous_amount | amount | raise_pct |
|---|---|---|---|
| Sameer | 48000 | 64000 | 33.33 |
| Nisha | 130000 | 165000 | 26.92 |
| Omar | 80000 | 98000 | 22.50 |
| Qasim | 60000 | 70000 | 16.67 |

LAG reads the earlier salary from history.

## Business insights
- Engineering has 4 of 10 employees and the highest average current salary (100,750); Support the lowest (33,500).
- Only 3 employees earn above the company average of 70,100, pulled up by one manager salary of 165,000.
- Sameer had the largest recorded raise (33.33%). Employees with a single salary row have no raise history yet.

[← All projects](../README.md)
