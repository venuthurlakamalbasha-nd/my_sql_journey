# Database Design interview questions

### 47. What is normalisation?

**Answer:** Organising tables to reduce redundancy.

**Explanation:** It prevents update, insert and delete anomalies.

### 48. What is 1NF?

**Answer:** Atomic values and no repeating groups.

**Explanation:** One fact per cell.

### 49. What is 2NF?

**Answer:** No partial dependency on a composite key.

**Explanation:** Applies on top of 1NF.

### 50. What is 3NF?

**Answer:** No transitive dependency of non-key columns.

**Explanation:** Applies on top of 2NF.

### 51. What is BCNF?

**Answer:** Every determinant is a superkey.

**Explanation:** Stricter than 3NF.

### 52. What is denormalisation?

**Answer:** Adding redundancy to speed reads.

**Explanation:** It needs a way to keep copies consistent.

### 53. What is an ER diagram?

**Answer:** A picture of entities and relationships.

**Explanation:** Used before creating tables.

### 54. What is cardinality?

**Answer:** How many rows relate to how many.

**Explanation:** 1:1, 1:N and M:N.

### 55. How is many-to-many implemented?

**Answer:** With a junction table.

**Explanation:** It holds two foreign keys.

```sql
SELECT COUNT(*) AS links FROM enrollments;
```

| links |
|---|
| 12 |

### 56. What is a candidate key?

**Answer:** Any minimal unique identifier.

**Explanation:** One is chosen as primary.

### 57. What is an alternate key?

**Answer:** A candidate key not chosen as primary.

**Explanation:** Declare it UNIQUE.

### 58. What is a surrogate key?

**Answer:** A system-generated identifier.

**Explanation:** It has no business meaning.

### 59. What is referential integrity?

**Answer:** Foreign keys must point to existing rows or be NULL.

**Explanation:** Enforced by constraints.

### 60. What is the difference between a schema and an instance?

**Answer:** Structure versus the data at a moment.

**Explanation:** In MySQL "schema" also means database.

### 61. OLTP versus OLAP?

**Answer:** Transaction processing versus analysis.

**Explanation:** OLTP is normalised; OLAP often uses star schemas.

### 62. What is a star schema?

**Answer:** A fact table surrounded by dimension tables.

**Explanation:** Common in data warehouses.
