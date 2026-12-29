# Database Setup Guide

## Which version?
This repository uses MySQL 8.0 syntax and was tested on 8.0.46. **MySQL 8.0 reached end of life in April 2026**, so for a new installation prefer **MySQL 8.4 LTS**. The scripts use common features, but they have not been run on 8.4.

## 1. Install MySQL Server
- **Windows:** download the MySQL installer (MSI) from <https://dev.mysql.com/downloads/mysql/>, run it, then use the MySQL Configurator to set the root password and start the service.
- **macOS:** download the DMG from the same page and follow the installer, or `brew install mysql@8.4`.
- **Ubuntu/Debian:** `sudo apt update && sudo apt install mysql-server`, then `sudo mysql_secure_installation`.

## 2. Install MySQL Workbench
Download it from <https://dev.mysql.com/downloads/workbench/> and run the installer. On Ubuntu you can also use the package from the MySQL APT repository.

## 3. Connect
1. Open Workbench and click **+** next to *MySQL Connections*.
2. Host `127.0.0.1`, port `3306`, user `root` (or your own user).
3. Click **Test Connection**, enter the password, then **OK**.

Command line: `mysql -u root -p` (on Ubuntu, `sudo mysql`).

## 4. Create a database and table
```sql
CREATE DATABASE IF NOT EXISTS practice_db;
USE practice_db;
CREATE TABLE notes (note_id INT AUTO_INCREMENT PRIMARY KEY, note VARCHAR(100) NOT NULL);
INSERT INTO notes (note) VALUES ('Hello SQL');
SELECT * FROM notes;
```

## 5. Load the sample databases
- Command line, from the `sample_databases` folder: `mysql -u root -p < setup_all.sql`
- Workbench: **File → Open SQL Script**, then run in order: departments, employees, customers, products, orders, students.

## 6. Run queries
In Workbench, `Ctrl+Enter` runs the current statement and `Ctrl+Shift+Enter` runs the script (`Cmd` on macOS). Lessons containing "Actual error" raise it deliberately.

**Safe update mode:** Workbench may stop `UPDATE`/`DELETE` with error 1175. For practice run `SET SQL_SAFE_UPDATES = 0;` (lesson files that need it already do).

## 7. Export and import
```bash
# Export (backup)
mysqldump -u root -p --routines --triggers --single-transaction sql_journey > sql_journey_backup.sql
# Import
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS restored_db"
mysql -u root -p restored_db < sql_journey_backup.sql
```
In Workbench use **Server → Data Export** and **Server → Data Import**. For CSV files use the *Table Data Import Wizard*.

## 8. Common errors
| Error | Meaning | Fix |
|---|---|---|
| 1045 Access denied | Wrong user or password | Check credentials and host |
| 1046 No database selected | Missing `USE` | `USE sql_journey;` |
| 1146 Table doesn't exist | Sample data not loaded | Run the setup scripts |
| 1054 Unknown column | Typo, or alias used in WHERE | Check names |
| 1055 ONLY_FULL_GROUP_BY | Column not grouped | Group or aggregate it |
| 1062 Duplicate entry | Unique key violated | Use a new value |
| 1064 Syntax error | Typo or reserved word as a name | Read the text after "near" |
| 1175 Safe update mode | UPDATE/DELETE without key | See section 6 |
| 1451 / 1452 Foreign key | Child exists / parent missing | Fix the order of changes |

## 9. Dialect differences
| Feature | MySQL | PostgreSQL | SQLite | SQL Server |
|---|---|---|---|---|
| Limit rows | `LIMIT n` | `LIMIT n` | `LIMIT n` | `TOP n` or `OFFSET ... FETCH` |
| Auto id | `AUTO_INCREMENT` | `GENERATED AS IDENTITY` | `INTEGER PRIMARY KEY` | `IDENTITY` |
| Concatenate | `CONCAT()` | `\|\|` or `CONCAT()` | `\|\|` | `+` or `CONCAT()` |
| NULL fallback | `IFNULL`, `COALESCE` | `COALESCE` | `IFNULL`, `COALESCE` | `ISNULL`, `COALESCE` |
| Current time | `NOW()` | `NOW()` | `datetime('now')` | `GETDATE()` |
| FULL OUTER JOIN | not supported | yes | 3.39+ | yes |
| INTERSECT / EXCEPT | 8.0.31+ | yes | yes | yes |
| Upsert | `ON DUPLICATE KEY UPDATE` | `ON CONFLICT` | `ON CONFLICT` | `MERGE` |
| Quote identifiers | backticks | double quotes | double quotes (backticks too) | brackets or double quotes |
| Stored procedures | yes | yes | no | yes |
| Type system | strict in strict mode | strict | flexible (type affinity) | strict |
