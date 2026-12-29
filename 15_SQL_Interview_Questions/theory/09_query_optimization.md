# Query Optimization interview questions

### 106. How do you investigate a slow query?

**Answer:** Measure, run EXPLAIN, check indexes, rewrite, measure again.

**Explanation:** The slow query log helps find candidates.

### 107. What does EXPLAIN show?

**Answer:** The planned access paths.

**Explanation:** EXPLAIN ANALYZE adds actual timings.

### 108. What is a full table scan?

**Answer:** Reading every row.

**Explanation:** Fine for tiny tables or unselective filters.

### 109. What is a covering index?

**Answer:** An index containing every column the query needs.

**Explanation:** Extra shows Using index.

### 110. What is the leftmost prefix rule?

**Answer:** A composite index is used from its first column.

**Explanation:** Order columns by how you filter.

### 111. What is a sargable condition?

**Answer:** One that can use an index.

**Explanation:** Avoid functions on indexed columns.

### 112. Why avoid SELECT *?

**Answer:** Extra data transfer and fragile code.

**Explanation:** It can also prevent covering indexes.

### 113. Do indexes speed up everything?

**Answer:** No.

**Explanation:** They slow writes and use space.

### 114. Why is a large OFFSET slow?

**Answer:** Skipped rows are still read.

**Explanation:** Use keyset pagination.

### 115. EXISTS or COUNT(*) > 0?

**Answer:** EXISTS.

**Explanation:** It can stop at the first match.

### 116. What is selectivity?

**Answer:** The fraction of rows a condition keeps.

**Explanation:** Indexes help most with few matching rows.
