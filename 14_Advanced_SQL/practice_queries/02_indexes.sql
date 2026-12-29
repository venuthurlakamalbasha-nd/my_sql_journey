-- Practice: Indexes: Clustered, Secondary, Unique and Composite  (14_Advanced_SQL)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Show indexes of the order_items table.
-- Solution:
SELECT index_name, seq_in_index, column_name FROM information_schema.statistics WHERE table_schema='sql_journey' AND table_name='order_items' ORDER BY index_name, seq_in_index;
-- Result:
-- INDEX_NAME | SEQ_IN_INDEX | COLUMN_NAME
-- -----------+--------------+--------------
-- order_id   | 1            | order_id
-- order_id   | 2            | product_id
-- PRIMARY    | 1            | order_item_id
-- product_id | 1            | product_id
