SELECT * FROM books;

SELECT title, price, stock_qty
FROM books
ORDER BY price DESC;

SELECT title, price
FROM books
WHERE price < 10.00
ORDER BY price;

SELECT title, published_year, price
FROM books
WHERE published_year > 2000
ORDER BY price;

SELECT title, price, stock_qty
FROM books
WHERE price < 12.00
  AND stock_qty > 30
  ORDER BY stock_qty;

SELECT DISTINCT country
FROM authors
ORDER BY country;

SELECT title
FROM books
WHERE author_id IS NULL;