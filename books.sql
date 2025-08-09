CREATE DATABASE book_lord;
USE book_lord;
CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE books (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(1000) NOT NULL,
    price VARCHAR(200) NOT NULL,
    rate VARCHAR(200),
    url VARCHAR(255),
    status VARCHAR(50),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

SELECT*
FROM books;

SELECT*
FROM categories;

SELECT *
FROM books
WHERE CASE rate
    WHEN 'One' THEN 1
    WHEN 'Two' THEN 2
    WHEN 'Three' THEN 3
    WHEN 'Four' THEN 4
    WHEN 'Five' THEN 5
    ELSE NULL
  END >= 3
  AND
  name LIKE '%Mr%';
  
SELECT *
FROM books
WHERE CASE rate
    WHEN 'One' THEN 1
    WHEN 'Two' THEN 2
    WHEN 'Three' THEN 3
    WHEN 'Four' THEN 4
    WHEN 'Five' THEN 5
    ELSE NULL
  END >= 3
  AND
CAST(REPLACE(price, '£', '') AS DECIMAL(10,2)) < 20;
  
SELECT *
FROM books
WHERE CASE rate
    WHEN 'One' THEN 1
    WHEN 'Two' THEN 2
    WHEN 'Three' THEN 3
    WHEN 'Four' THEN 4
    WHEN 'Five' THEN 5
    ELSE NULL
  END != 3;
  
SELECT *
FROM books
WHERE CASE rate
    WHEN 'One' THEN 1
    WHEN 'Two' THEN 2
    WHEN 'Three' THEN 3
    WHEN 'Four' THEN 4
    WHEN 'Five' THEN 5
    ELSE NULL
  END in (3,4,1)
  and
  CAST(REPLACE(price, '£', '') AS DECIMAL(10,2)) BETWEEN 10 AND 40 ;
  
  SELECT *
  FROM books
  ORDER BY CAST(REPLACE(price, '£', '') AS DECIMAL(10,2)) DESC
  LIMIT 5;
  
  SELECT *
  FROM books
  ORDER BY CAST(REPLACE(price, '£', '') AS DECIMAL(10,2)),
  CASE rate
    WHEN 'One' THEN 1
    WHEN 'Two' THEN 2
    WHEN 'Three' THEN 3
    WHEN 'Four' THEN 4
    WHEN 'Five' THEN 5
    ELSE NULL
  END DESC
  LIMIT 20,10;
  
INSERT INTO categories (name)
VALUES ('New Category');

INSERT INTO books (name, rate, price, category_id)
VALUES 
  ('Book 1', 'Three', '£14.99',51),
  ('Book 2', 'Four', '£19.99', 51),
  ('Book 3', 'Five', '£22.50', 51),
  ('Book 4', 'Two', '£9.99', 51),
  ('Book 5', 'Three', '£17.50', 51);
  
UPDATE books
SET rate = 'Three'
WHERE CAST(REPLACE(price, '£', '') AS DECIMAL(10,2)) <= 20
LIMIT 2000;

DELETE 
FROM books
WHERE CAST(REPLACE(price, '£', '') AS DECIMAL(10,2)) >= 50
AND 
 CASE rate
    WHEN 'One' THEN 1
    WHEN 'Two' THEN 2
    WHEN 'Three' THEN 3
    WHEN 'Four' THEN 4
    WHEN 'Five' THEN 5
    ELSE NULL
  END = 3
  LIMIT 2000;
  
SELECT count(*)
FROM books
WHERE name LIKE '%Secret%'
and
CAST(REPLACE(price, '£', '') AS DECIMAL(10,2)) BETWEEN 10 and 25;

SELECT MIN(CAST(REPLACE(price, '£', '') AS DECIMAL(10,2))) as min_price,
max(CAST(REPLACE(price, '£', '') AS DECIMAL(10,2))) as max_price
FROM books
WHERE CASE rate
    WHEN 'One' THEN 1
    WHEN 'Two' THEN 2
    WHEN 'Three' THEN 3
    WHEN 'Four' THEN 4
    WHEN 'Five' THEN 5
    ELSE NULL
  END = 5;
  
  SELECT AVG(CAST(REPLACE(price, '£', '') AS DECIMAL(10,2))) as avg_price
FROM books
WHERE CASE rate
    WHEN 'One' THEN 1
    WHEN 'Two' THEN 2
    WHEN 'Three' THEN 3
    WHEN 'Four' THEN 4
    WHEN 'Five' THEN 5
    ELSE NULL
  END = 5;
  
SELECT SUM(CAST(REPLACE(price, '£', '') AS DECIMAL(10,2))) as sum_price
FROM books
WHERE CAST(REPLACE(price, '£', '') AS DECIMAL(10,2)) BETWEEN 10 and 40
AND 
 CASE rate
    WHEN 'One' THEN 1
    WHEN 'Two' THEN 2
    WHEN 'Three' THEN 3
    WHEN 'Four' THEN 4
    WHEN 'Five' THEN 5
    ELSE NULL
  END = 2;
  
  CREATE TABLE table_req AS
  SELECT b.name as book_name , c.name as cat_name, b.rate , b.price
  FROM books as b INNER JOIN categories as c
  on b.category_id = c.id;
  
  SELECT rate , COUNT(*) as count
FROM books
WHERE CAST(REPLACE(price, '£', '') AS DECIMAL(10,2)) BETWEEN 20 and 30
GROUP BY rate;

  SELECT category_id , COUNT(*) as count
FROM books
WHERE CAST(REPLACE(price, '£', '') AS DECIMAL(10,2)) BETWEEN 20 and 30
GROUP BY category_id
HAVING 
  COUNT(*) > 10;
  
  SELECT *
  FROM books
  WHERE category_id = (
  SELECT id
  FROM categories
  WHERE name = 'Music'
);

