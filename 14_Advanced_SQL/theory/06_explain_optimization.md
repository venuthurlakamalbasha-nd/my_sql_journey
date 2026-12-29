# EXPLAIN, Query Plans, Query and Index Optimisation

**Level:** Advanced  |  **Folder:** `14_Advanced_SQL`  |  [Examples](../examples/06_explain_optimization.sql) · [Practice](../practice_queries/06_explain_optimization.sql)

## 1. Introduction and definition

`EXPLAIN` shows how the database plans to run a query. **Optimisation** means getting the same result with less work.

## 2. Why do we use it?

Slow queries hurt users and servers.

## 3. Real-world use

Fixing slow dashboards and APIs.

## 4. Syntax

```sql
EXPLAIN SELECT ...;
EXPLAIN ANALYZE SELECT ...;   -- MySQL 8.0.18+, actually runs the query
```

## 5. Syntax explained

Read `type` (access method), `key` (index used), `rows` (estimate) and `Extra`. `ALL` is a full scan. On very small tables a scan can be the right choice.

## Key comparisons and diagrams

**Checklist**
1. Select only needed columns.
2. Filter early and use indexed columns.
3. Keep predicates *sargable*: no function around an indexed column.
4. A leading wildcard `LIKE '%abc'` cannot use a B-tree index.
5. Match data types (avoid implicit conversion).
6. Use `UNION ALL` when duplicates are impossible or wanted.
7. Prefer keyset pagination over large OFFSET.
8. Keep statistics fresh with `ANALYZE TABLE`.
9. Measure before and after.

## 6. Sample tables

Load them first: see [DATABASE_SETUP_GUIDE](../../DATABASE_SETUP_GUIDE.md).

**`orders`**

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

## 7. Examples, output and explanation

### Program 20: Non-sargable versus sargable

```sql
DROP TABLE IF EXISTS demo_ev;
CREATE TABLE demo_ev (id INT AUTO_INCREMENT PRIMARY KEY, event_date DATE NOT NULL, note VARCHAR(20), KEY idx_date (event_date));
INSERT INTO demo_ev (event_date, note) WITH RECURSIVE n AS (SELECT 0 AS x UNION ALL SELECT x+1 FROM n WHERE x<999) SELECT DATE_ADD('2022-01-01', INTERVAL x DAY), 'e' FROM n;
ANALYZE TABLE demo_ev;
EXPLAIN SELECT * FROM demo_ev WHERE YEAR(event_date)=2024 AND MONTH(event_date)=1;
EXPLAIN SELECT * FROM demo_ev WHERE event_date>='2024-01-01' AND event_date<'2024-02-01';
```

**Expected output:**

| Table | Op | Msg_type | Msg_text |
|---|---|---|---|
| sql_journey.demo_ev | analyze | status | OK |

| id | select_type | table | partitions | type | possible_keys | key | key_len | ref | rows | filtered | Extra |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | SIMPLE | demo_ev | NULL | ALL | NULL | NULL | NULL | NULL | 1000 | 100.0 | Using where |

| id | select_type | table | partitions | type | possible_keys | key | key_len | ref | rows | filtered | Extra |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | SIMPLE | demo_ev | NULL | range | idx_date | idx_date | 3 | NULL | 31 | 100.0 | Using index condition |

**Explanation:** The range version uses `idx_date`; wrapping the column in functions forces a scan.

### Program 21: EXPLAIN ANALYZE

```sql
EXPLAIN ANALYZE SELECT COUNT(*) FROM demo_ev WHERE event_date>='2024-01-01' AND event_date<'2024-02-01';
```

*Output depends on when and where you run it; the values below are one sample run.*

| EXPLAIN |
|---|
| -> Aggregate: count(0)  (cost=9.57 rows=1) (actual time=0.0191..0.0191 rows=1 loops=1)     -> Filter: ((demo_ev.event_date >= DATE'2024-01-01') and (demo_ev.event_date < DATE'2024-02-01'))  (cost=6.47 rows=31) (actual time=0.0107..0.0156 rows=31 loops=1)         -> Covering index range scan on demo_ev using idx_date over ('2024-01-01' <= event_date < '2024-02-01')  (cost=6.47 rows=31) (actual time=0.00921..0.0116 rows=31 loops=1)  |

**Explanation:** Shows real timings, which differ on every machine. (Run the previous program first.)

### Program 22: Keyset pagination

```sql
SELECT id, event_date FROM demo_ev WHERE id > 500 ORDER BY id LIMIT 3;
DROP TABLE demo_ev;
```

**Expected output:**

| id | event_date |
|---|---|
| 501 | 2023-05-16 |
| 502 | 2023-05-17 |
| 503 | 2023-05-18 |

**Explanation:** Seeks directly to the next page instead of skipping rows.

## 8. Common mistakes

- Adding indexes without checking the plan.

## 9. Interview questions

**Q. What does type=ALL mean?**  
A full table scan.

## 10. Practice problems

1. Explain a lookup by primary key on orders.


Solutions: [practice_queries/06_explain_optimization.sql](../practice_queries/06_explain_optimization.sql)
