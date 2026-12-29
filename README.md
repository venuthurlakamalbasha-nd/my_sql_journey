# MY SQL JOURNEY 📊

**Learning SQL from Fundamentals to Advanced Database Querying.**

## Introduction
This repository holds my SQL notes, runnable examples, practice problems and projects, from first `SELECT` to window functions, transactions and query optimisation.

## Learning objectives
- Write correct, readable queries for real business questions.
- Design normalised relational schemas with constraints.
- Use joins, subqueries, CTEs and window functions confidently.
- Understand transactions, indexes and execution plans.
- Prepare for Data Analyst, Data Scientist, AI/ML Engineer, SQL Developer and Business Analyst interviews.

## SQL environment
MySQL 8.0 syntax (scripts tested on MySQL 8.0.46). MySQL 8.0 reached end of life in April 2026; see the [setup guide](DATABASE_SETUP_GUIDE.md) for version advice.

## Topics covered
| # | Topic |
|---|---|
| 01 | [SQL introduction](01_SQL_Introduction/README.md) |
| 02 | [Data types and constraints](02_Data_Types_And_Constraints/README.md) |
| 03 | [DDL, DML, DQL, DCL, TCL](03_SQL_Commands/README.md) |
| 04 | [Operators](04_SQL_Operators/README.md) |
| 05 | [Filtering and sorting](05_Filtering_And_Sorting/README.md) |
| 06 | [Functions](06_SQL_Functions/README.md) |
| 07 | [Aggregation](07_SQL_Aggregation/README.md) |
| 08 | [Joins](08_SQL_Joins/README.md) |
| 09 | [Subqueries](09_SQL_Subqueries/README.md) |
| 10 | [Set operations](10_Set_Operations/README.md) |
| 11 | [Common table expressions](11_CTE/README.md) |
| 12 | [Window functions](12_Window_Functions/README.md) |
| 13 | [Database design](13_Database_Design/README.md) |
| 14 | [Advanced SQL](14_Advanced_SQL/README.md) |
| 15 | [Interview questions](15_SQL_Interview_Questions/README.md) |
| 16 | [Coding practice](16_SQL_Coding_Practice/README.md) |
| 17 | [Real-world projects](17_Real_World_Projects/README.md) |

## Repository structure
```text
My-SQL-Journey/
├── README.md, LEARNING_ROADMAP.md, INTERVIEW_QUESTIONS.md
├── SQL_CHEAT_SHEET.md, DATABASE_SETUP_GUIDE.md
├── CONTRIBUTING.md, LICENSE, .gitignore
├── sample_databases/          reusable schema and data scripts
├── 01_... to 16_...           README, theory/, examples/, practice_queries/
└── 17_Real_World_Projects/    four projects
```

## Learning progress tracker
- [ ] 01 SQL introduction
- [ ] 02 Data types and constraints
- [ ] 03 DDL, DML, DQL, DCL, TCL
- [ ] 04 Operators
- [ ] 05 Filtering and sorting
- [ ] 06 Functions
- [ ] 07 Aggregation
- [ ] 08 Joins
- [ ] 09 Subqueries
- [ ] 10 Set operations
- [ ] 11 Common table expressions
- [ ] 12 Window functions
- [ ] 13 Database design
- [ ] 14 Advanced SQL
- [ ] 15 Interview questions
- [ ] 16 Coding practice
- [ ] 17 Real-world projects

## Practice statistics
| Item | Count |
|---|---|
| Lessons (folders 01–14) | 70 |
| Worked example programs | 255 |
| Lesson practice problems | 185 |
| Coding problems: Beginner | 55 |
| Coding problems: Intermediate | 50 |
| Coding problems: Advanced | 55 |
| **Coding problems: total** | **160** |
| Interview questions with answers | 116 |
| Project tasks | 33 |

### My solved count
- [ ] Beginner (55)
- [ ] Intermediate (50)
- [ ] Advanced (55)

## Real-world projects
- [Employee Database](17_Real_World_Projects/Employee_Database/README.md)
- [E-Commerce Sales Analysis](17_Real_World_Projects/ECommerce_Sales_Analysis/README.md)
- [Student Management](17_Real_World_Projects/Student_Management/README.md)
- [Banking Database](17_Real_World_Projects/Banking_Database/README.md)

## Interview preparation
[All questions](INTERVIEW_QUESTIONS.md) · [By category](15_SQL_Interview_Questions/README.md) · [Coding practice](16_SQL_Coding_Practice/README.md)

## How to execute SQL files
```bash
cd sample_databases
mysql -u root -p < setup_all.sql
cd ..
mysql -u root -p --table < 01_SQL_Introduction/examples/01_sql_and_databases.sql
```
Some lesson files raise errors on purpose (noted at the top); add `--force` to continue past them. In MySQL Workbench, open a file and run it statement by statement. Details: [DATABASE_SETUP_GUIDE.md](DATABASE_SETUP_GUIDE.md).

## Tools used
MySQL 8.0, MySQL Workbench, Git, GitHub, Markdown, Python (parameterized query example).

## Future learning goals
- [ ] PostgreSQL features (JSONB, materialised views)
- [ ] Data warehousing and star schemas
- [ ] Connect SQL to Power BI dashboards
- [ ] Use SQL with Python and pandas
- [ ] Larger datasets and performance tuning

## License
[MIT](LICENSE)
