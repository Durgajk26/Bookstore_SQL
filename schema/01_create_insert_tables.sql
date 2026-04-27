-- Authors
CREATE TABLE authors (
    author_id    SERIAL PRIMARY KEY,
    first_name   VARCHAR(50),
    last_name    VARCHAR(50),
    country      VARCHAR(50),
    birth_year   INT
);

-- Genres
CREATE TABLE genres (
    genre_id    SERIAL PRIMARY KEY,
    genre_name  VARCHAR(50)
);

-- Books
CREATE TABLE books (
    book_id        SERIAL PRIMARY KEY,
    author_id      INT REFERENCES authors(author_id),
    genre_id       INT REFERENCES genres(genre_id),
    title          VARCHAR(150),
    price          NUMERIC(6,2),
    stock_qty      INT,
    published_year INT
);

-- Customers
CREATE TABLE customers (
    customer_id  SERIAL PRIMARY KEY,
    full_name    VARCHAR(100),
    email        VARCHAR(100),
    city         VARCHAR(50),
    joined_date  DATE
);

-- Sales
CREATE TABLE sales (
    sale_id      SERIAL PRIMARY KEY,
    book_id      INT REFERENCES books(book_id),
    customer_id  INT REFERENCES customers(customer_id),
    quantity     INT,
    sale_date    DATE,
    total_amount NUMERIC(8,2)
);

-- Insert authors
INSERT INTO authors (first_name, last_name, country, birth_year) VALUES
('George',    'Orwell',       'United Kingdom', 1903),
('Toni',      'Morrison',     'United States',  1931),
('Haruki',    'Murakami',     'Japan',          1949),
('Chimamanda','Adichie',      'Nigeria',        1977),
('Gabriel',   'Garcia Marquez','Colombia',      1927),
('J.K.',      'Rowling',      'United Kingdom', 1965),
('Yuval',     'Harari',       'Israel',         1976),
('Agatha',    'Christie',     'United Kingdom', 1890);

-- Insert genres
INSERT INTO genres (genre_name) VALUES
('Fiction'), ('Non-Fiction'), ('Mystery'), ('Fantasy'), ('Historical Fiction');

-- Insert books
INSERT INTO books (author_id, genre_id, title, price, stock_qty, published_year) VALUES
(1, 1,  '1984',                          9.99,  45, 1949),
(1, 1,  'Animal Farm',                   7.99,  60, 1945),
(2, 1,  'Beloved',                       11.99, 30, 1987),
(3, 1,  'Norwegian Wood',                10.99, 25, 1987),
(3, 1,  'Kafka on the Shore',            12.99, 20, 2002),
(4, 1,  'Purple Hibiscus',               9.49,  35, 2003),
(4, 2,  'We Should All Be Feminists',    6.99,  80, 2014),
(5, 5,  'One Hundred Years of Solitude', 13.99, 15, 1967),
(6, 4,  'Harry Potter and the Philosopher''s Stone', 14.99, 100, 1997),
(7, 2,  'Sapiens',                       15.99, 50, 2011),
(7, 2,  'Homo Deus',                     14.49, 40, 2015),
(8, 3,  'Murder on the Orient Express',  8.99,  55, 1934),
(8, 3,  'And Then There Were None',      8.49,  50, 1939);

-- Insert customers
INSERT INTO customers (full_name, email, city, joined_date) VALUES
('Priya Sharma',    'priya@email.com',   'Mumbai',    '2022-01-15'),
('James Okafor',    'james@email.com',   'Lagos',     '2022-03-22'),
('Sofia Andersen',  'sofia@email.com',   'Copenhagen','2021-11-05'),
('Rajan Mehta',     'rajan@email.com',   'Delhi',     '2023-02-10'),
('Amara Diallo',    'amara@email.com',   'Dakar',     '2022-07-18'),
('Lena Bauer',      'lena@email.com',    'Berlin',    '2021-06-30'),
('Carlos Vega',     'carlos@email.com',  'Mexico City','2023-05-12'),
('Yuki Tanaka',     'yuki@email.com',    'Tokyo',     '2022-09-01'),
('Emma Wilson',     'emma@email.com',    'London',    '2024-01-20'),
('Noah Petersen',   'noah@email.com',    'Oslo',      '2021-04-14');

-- Insert sales
INSERT INTO sales (book_id, customer_id, quantity, sale_date, total_amount) VALUES
(1,  1, 2, '2024-01-10', 19.98),
(9,  1, 1, '2024-01-15', 14.99),
(10, 2, 1, '2024-01-20', 15.99),
(12, 3, 1, '2024-02-01',  8.99),
(1,  4, 1, '2024-02-14',  9.99),
(7,  5, 3, '2024-02-20', 20.97),
(3,  6, 1, '2024-03-05', 11.99),
(8,  7, 1, '2024-03-10', 13.99),
(4,  8, 2, '2024-03-15', 21.98),
(10, 8, 1, '2024-03-20', 15.99),
(9,  9, 1, '2024-04-01', 14.99),
(13, 10,1, '2024-04-05',  8.49),
(2,  1, 1, '2024-04-10',  7.99),
(11, 3, 1, '2024-04-18', 14.49),
(6,  4, 2, '2024-05-01', 18.98),
(5,  6, 1, '2024-05-12', 12.99),
(10, 2, 1, '2024-05-20', 15.99),
(1,  7, 1, '2024-06-01',  9.99),
(9,  5, 1, '2024-06-10', 14.99),
(7,  10,2, '2024-06-15', 13.98);