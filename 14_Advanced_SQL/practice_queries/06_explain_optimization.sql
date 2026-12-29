-- Practice: EXPLAIN, Query Plans, Query and Index Optimisation  (14_Advanced_SQL)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Explain a lookup by primary key on orders.
-- Solution:
EXPLAIN SELECT * FROM orders WHERE order_id=1001;
-- Result:
-- id | select_type | table  | partitions | type  | possible_keys | key     | key_len | ref   | rows | filtered | Extra
-- ---+-------------+--------+------------+-------+---------------+---------+---------+-------+------+----------+------
-- 1  | SIMPLE      | orders | NULL       | const | PRIMARY       | PRIMARY | 4       | const | 1    | 100.0    | NULL
