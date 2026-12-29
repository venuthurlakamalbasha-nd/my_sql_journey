-- Practice: Constraints: NOT NULL, UNIQUE, PRIMARY KEY, FOREIGN KEY, CHECK, DEFAULT, AUTO_INCREMENT  (02_Data_Types_And_Constraints)
-- Try each problem yourself before reading the solution under it.
USE sql_journey;

-- Problem 1: Create a table demo_book with an auto id, a required title and a price that must be positive, then insert one book.
-- Solution:
DROP TABLE IF EXISTS demo_book;
CREATE TABLE demo_book (book_id INT AUTO_INCREMENT PRIMARY KEY, title VARCHAR(80) NOT NULL, price DECIMAL(8,2) CHECK (price > 0));
INSERT INTO demo_book (title, price) VALUES ('Learning SQL', 499);
SELECT * FROM demo_book;
DROP TABLE demo_book;
-- Result:
-- book_id | title        | price
-- --------+--------------+-------
-- 1       | Learning SQL | 499.00
