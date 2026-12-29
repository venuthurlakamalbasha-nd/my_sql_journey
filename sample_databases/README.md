# Sample databases

All tables live in the `sql_journey` database. Run order: departments, employees, customers, products, orders, students.
Or from this folder: `mysql -u root -p < setup_all.sql`. Every script drops and recreates its own tables, so use it only for practice data.

```mermaid
erDiagram
    departments ||--o{ employees : has
    employees ||--o{ employees : manages
    customers ||--o{ orders : places
    orders ||--|{ order_items : contains
    products ||--o{ order_items : sold_in
    students ||--o{ enrollments : makes
    courses ||--o{ enrollments : receives
```
