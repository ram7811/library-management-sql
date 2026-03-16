-- ============================================================
--  LIBRARY MANAGEMENT SYSTEM - SQL Project
-- ============================================================

-- ============================================================
--  SECTION 1: SCHEMA (CREATE TABLES)
-- ============================================================

-- Drop tables if they already exist (for re-runs)
DROP TABLE IF EXISTS fines;
DROP TABLE IF EXISTS borrowings;
DROP TABLE IF EXISTS book_copies;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS authors;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS members;
DROP TABLE IF EXISTS staff;

-- Authors
CREATE TABLE authors (
    author_id   INT PRIMARY KEY AUTO_INCREMENT,
    first_name  VARCHAR(50) NOT NULL,
    last_name   VARCHAR(50) NOT NULL,
    nationality VARCHAR(50),
    birth_year  INT
);

-- Categories / Genres
    CREATE TABLE categories (
        category_id   INT PRIMARY KEY AUTO_INCREMENT,
        category_name VARCHAR(50) NOT NULL,
        description   TEXT
    );

-- Books
CREATE TABLE books (
    book_id       INT PRIMARY KEY AUTO_INCREMENT,
    title         VARCHAR(200) NOT NULL,
    author_id     INT NOT NULL,
    category_id   INT NOT NULL,
    isbn          VARCHAR(20) UNIQUE,
    publisher     VARCHAR(100),
    publish_year  INT,
    total_copies  INT DEFAULT 1,
    FOREIGN KEY (author_id)   REFERENCES authors(author_id),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- Individual physical copies of books
CREATE TABLE book_copies (
    copy_id    INT PRIMARY KEY AUTO_INCREMENT,
    book_id    INT NOT NULL,
    status     ENUM('available', 'borrowed', 'damaged', 'lost') DEFAULT 'available',
    shelf_location VARCHAR(20),
    FOREIGN KEY (book_id) REFERENCES books(book_id)
);

-- Library members
CREATE TABLE members (
    member_id    INT PRIMARY KEY AUTO_INCREMENT,
    first_name   VARCHAR(50) NOT NULL,
    last_name    VARCHAR(50) NOT NULL,
    email        VARCHAR(100) UNIQUE NOT NULL,
    phone        VARCHAR(20),
    address      TEXT,
    join_date    DATE NOT NULL,
    membership_type ENUM('student', 'adult', 'senior') DEFAULT 'adult',
    is_active    BOOLEAN DEFAULT TRUE
);

-- Library staff
CREATE TABLE staff (
    staff_id   INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name  VARCHAR(50) NOT NULL,
    role       ENUM('librarian', 'assistant', 'manager') NOT NULL,
    email      VARCHAR(100) UNIQUE NOT NULL,
    hire_date  DATE NOT NULL
);

-- Borrowing records
CREATE TABLE borrowings (
    borrowing_id  INT PRIMARY KEY AUTO_INCREMENT,
    copy_id       INT NOT NULL,
    member_id     INT NOT NULL,
    staff_id      INT NOT NULL,
    borrow_date   DATE NOT NULL,
    due_date      DATE NOT NULL,
    return_date   DATE,
    status        ENUM('active', 'returned', 'overdue') DEFAULT 'active',
    FOREIGN KEY (copy_id)   REFERENCES book_copies(copy_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id),
    FOREIGN KEY (staff_id)  REFERENCES staff(staff_id)
);

-- Fines for overdue books
CREATE TABLE fines (
    fine_id       INT PRIMARY KEY AUTO_INCREMENT,
    borrowing_id  INT NOT NULL,
    member_id     INT NOT NULL,
    fine_amount   DECIMAL(6,2) NOT NULL,
    issued_date   DATE NOT NULL,
    paid_date     DATE,
    is_paid       BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (borrowing_id) REFERENCES borrowings(borrowing_id),
    FOREIGN KEY (member_id)    REFERENCES members(member_id)
);


-- ============================================================
--  SECTION 2: SAMPLE DATA (INSERT)
-- ============================================================

-- Authors
INSERT INTO authors (first_name, last_name, nationality, birth_year) VALUES
('George',    'Orwell',      'British',    1903),
('J.K.',      'Rowling',     'British',    1965),
('Yuval',     'Harari',      'Israeli',    1976),
('Agatha',    'Christie',    'British',    1890),
('J.R.R.',    'Tolkien',     'British',    1892),
('Paulo',     'Coelho',      'Brazilian',  1947),
('Stephen',   'King',        'American',   1947),
('Toni',      'Morrison',    'American',   1931);

-- Categories
INSERT INTO categories (category_name, description) VALUES
('Fiction',        'Narrative literary works'),
('Non-Fiction',    'Factual and informational books'),
('Mystery',        'Detective and crime stories'),
('Fantasy',        'Magical and imaginative worlds'),
('Science',        'Scientific topics and discoveries'),
('History',        'Historical events and biographies'),
('Horror',         'Scary and suspenseful stories'),
('Self-Help',      'Personal development books');

-- Books
INSERT INTO books (title, author_id, category_id, isbn, publisher, publish_year, total_copies) VALUES
('1984',                              1, 1, '978-0451524935', 'Secker & Warburg',    1949, 3),
('Animal Farm',                       1, 1, '978-0451526342', 'Secker & Warburg',    1945, 2),
('Harry Potter and the Sorcerers Stone', 2, 4, '978-0439708180', 'Bloomsbury',      1997, 4),
('Harry Potter and the Chamber of Secrets', 2, 4, '978-0439064873', 'Bloomsbury',   1998, 3),
('Sapiens',                           3, 2, '978-0062316097', 'Harper Collins',      2011, 3),
('Murder on the Orient Express',       4, 3, '978-0062693662', 'Collins Crime Club', 1934, 2),
('The Hobbit',                        5, 4, '978-0547928227', 'George Allen & Unwin',1937, 3),
('The Lord of the Rings',             5, 4, '978-0544003415', 'George Allen & Unwin',1954, 2),
('The Alchemist',                     6, 1, '978-0062315007', 'HarperOne',           1988, 4),
('The Shining',                       7, 7, '978-0307743657', 'Doubleday',           1977, 2),
('It',                                7, 7, '978-1501142970', 'Viking Press',         1986, 2),
('Beloved',                           8, 1, '978-1400033416', 'Alfred A. Knopf',     1987, 2);

-- Book Copies
INSERT INTO book_copies (book_id, status, shelf_location) VALUES
-- 1984 (3 copies)
(1, 'available', 'A1-01'), (1, 'borrowed',  'A1-01'), (1, 'available', 'A1-01'),
-- Animal Farm (2 copies)
(2, 'available', 'A1-02'), (2, 'available', 'A1-02'),
-- Harry Potter 1 (4 copies)
(3, 'available', 'B2-01'), (3, 'borrowed',  'B2-01'), (3, 'available', 'B2-01'), (3, 'damaged', 'B2-01'),
-- Harry Potter 2 (3 copies)
(4, 'available', 'B2-02'), (4, 'borrowed',  'B2-02'), (4, 'available', 'B2-02'),
-- Sapiens (3 copies)
(5, 'available', 'C3-01'), (5, 'available', 'C3-01'), (5, 'borrowed',  'C3-01'),
-- Murder on the Orient Express (2 copies)
(6, 'available', 'D4-01'), (6, 'borrowed',  'D4-01'),
-- The Hobbit (3 copies)
(7, 'available', 'B2-03'), (7, 'available', 'B2-03'), (7, 'borrowed',  'B2-03'),
-- LOTR (2 copies)
(8, 'available', 'B2-04'), (8, 'available', 'B2-04'),
-- The Alchemist (4 copies)
(9, 'available', 'A1-03'), (9, 'borrowed',  'A1-03'), (9, 'available', 'A1-03'), (9, 'available', 'A1-03'),
-- The Shining (2 copies)
(10, 'available', 'E5-01'), (10, 'borrowed', 'E5-01'),
-- It (2 copies)
(11, 'available', 'E5-02'), (11, 'available', 'E5-02'),
-- Beloved (2 copies)
(12, 'available', 'A1-04'), (12, 'available', 'A1-04');

-- Members
INSERT INTO members (first_name, last_name, email, phone, join_date, membership_type) VALUES
('Alice',   'Johnson',  'alice@email.com',   '555-1001', '2022-01-15', 'adult'),
('Bob',     'Smith',    'bob@email.com',     '555-1002', '2022-03-20', 'student'),
('Carol',   'Williams', 'carol@email.com',   '555-1003', '2021-11-05', 'adult'),
('David',   'Brown',    'david@email.com',   '555-1004', '2023-02-10', 'senior'),
('Eva',     'Davis',    'eva@email.com',     '555-1005', '2022-07-18', 'student'),
('Frank',   'Miller',   'frank@email.com',   '555-1006', '2021-05-22', 'adult'),
('Grace',   'Wilson',   'grace@email.com',   '555-1007', '2023-08-30', 'student'),
('Henry',   'Moore',    'henry@email.com',   '555-1008', '2020-12-01', 'adult'),
('Irene',   'Taylor',   'irene@email.com',   '555-1009', '2022-09-14', 'senior'),
('James',   'Anderson', 'james@email.com',   '555-1010', '2023-01-07', 'adult');

-- Staff
INSERT INTO staff (first_name, last_name, role, email, hire_date) VALUES
('Sarah',  'Connor',  'manager',    'sarah@library.com',  '2018-06-01'),
('Mike',   'Turner',  'librarian',  'mike@library.com',   '2019-03-15'),
('Lucy',   'Park',    'assistant',  'lucy@library.com',   '2021-09-01');

-- Borrowings
INSERT INTO borrowings (copy_id, member_id, staff_id, borrow_date, due_date, return_date, status) VALUES
(2,  1, 2, '2025-02-01', '2025-02-15', '2025-02-14', 'returned'),
(7,  2, 2, '2025-02-10', '2025-02-24', '2025-02-25', 'returned'),  -- 1 day overdue
(11, 3, 3, '2025-03-01', '2025-03-15', '2025-03-15', 'returned'),
(16, 4, 2, '2025-03-05', '2025-03-19', NULL,          'overdue'),
(21, 5, 3, '2025-03-08', '2025-03-22', '2025-03-20', 'returned'),
(26, 6, 2, '2025-03-10', '2025-03-24', NULL,          'active'),
(19, 7, 3, '2025-03-11', '2025-03-25', NULL,          'active'),
(14, 8, 2, '2025-02-20', '2025-03-06', NULL,          'overdue'),
(29, 9, 3, '2025-03-12', '2025-03-26', NULL,          'active'),
(8,  10, 2, '2025-03-01', '2025-03-15', NULL,         'overdue');

-- Fines
INSERT INTO fines (borrowing_id, member_id, fine_amount, issued_date, paid_date, is_paid) VALUES
(2,  2, 0.50,  '2025-02-26', '2025-03-01', TRUE),   -- Bob returned 1 day late
(4,  4, 5.00,  '2025-03-20', NULL,          FALSE),  -- David still overdue
(8,  8, 3.50,  '2025-03-07', NULL,          FALSE),  -- Henry overdue
(10, 10, 2.00, '2025-03-16', NULL,          FALSE);  -- James overdue


-- ============================================================
--  SECTION 3: USEFUL QUERIES
-- ============================================================

-- 1. List all books with their author and category
SELECT 
    b.title,
    CONCAT(a.first_name, ' ', a.last_name) AS author,
    c.category_name,
    b.publish_year,
    b.total_copies
FROM books b
JOIN authors a    ON b.author_id = a.author_id
JOIN categories c ON b.category_id = c.category_id
ORDER BY b.title;

-- --------------------------------------------------------
-- 2. Check availability of all books
SELECT 
    b.title,
    CONCAT(a.first_name, ' ', a.last_name) AS author,
    COUNT(bc.copy_id) AS total_copies,
    SUM(CASE WHEN bc.status = 'available' THEN 1 ELSE 0 END) AS available_copies,
    SUM(CASE WHEN bc.status = 'borrowed'  THEN 1 ELSE 0 END) AS borrowed_copies
FROM books b
JOIN authors a     ON b.author_id = a.author_id
JOIN book_copies bc ON b.book_id = bc.book_id
GROUP BY b.book_id, b.title, author
ORDER BY available_copies DESC;

-- --------------------------------------------------------
-- 3. View all currently active/overdue borrowings
SELECT 
    br.borrowing_id,
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    b.title AS book_title,
    br.borrow_date,
    br.due_date,
    br.status,
    DATEDIFF(CURDATE(), br.due_date) AS days_overdue
FROM borrowings br
JOIN members m     ON br.member_id = m.member_id
JOIN book_copies bc ON br.copy_id = bc.copy_id
JOIN books b       ON bc.book_id = b.book_id
WHERE br.status IN ('active', 'overdue')
ORDER BY br.due_date ASC;

-- --------------------------------------------------------
-- 4. Members with unpaid fines
SELECT 
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    m.email,
    COUNT(f.fine_id)      AS number_of_fines,
    SUM(f.fine_amount)    AS total_unpaid_fines
FROM fines f
JOIN members m ON f.member_id = m.member_id
WHERE f.is_paid = FALSE
GROUP BY m.member_id, member_name, m.email
ORDER BY total_unpaid_fines DESC;

-- --------------------------------------------------------
-- 5. Most borrowed books (all time)
SELECT 
    b.title,
    CONCAT(a.first_name, ' ', a.last_name) AS author,
    COUNT(br.borrowing_id) AS times_borrowed
FROM borrowings br
JOIN book_copies bc ON br.copy_id = bc.copy_id
JOIN books b        ON bc.book_id = b.book_id
JOIN authors a      ON b.author_id = a.author_id
GROUP BY b.book_id, b.title, author
ORDER BY times_borrowed DESC;

-- --------------------------------------------------------
-- 6. Most active members
SELECT 
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    m.membership_type,
    COUNT(br.borrowing_id) AS total_borrowings
FROM members m
JOIN borrowings br ON m.member_id = br.member_id
GROUP BY m.member_id, member_name, m.membership_type
ORDER BY total_borrowings DESC;

-- --------------------------------------------------------
-- 7. Books by category count
SELECT 
    c.category_name,
    COUNT(b.book_id)        AS number_of_titles,
    SUM(b.total_copies)     AS total_copies
FROM categories c
LEFT JOIN books b ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name
ORDER BY number_of_titles DESC;

-- --------------------------------------------------------
-- 8. Borrowing history for a specific member (e.g., member_id = 2)
SELECT 
    b.title,
    br.borrow_date,
    br.due_date,
    br.return_date,
    br.status,
    COALESCE(f.fine_amount, 0) AS fine_amount,
    f.is_paid
FROM borrowings br
JOIN book_copies bc ON br.copy_id = bc.copy_id
JOIN books b        ON bc.book_id = b.book_id
LEFT JOIN fines f   ON f.borrowing_id = br.borrowing_id
WHERE br.member_id = 2
ORDER BY br.borrow_date DESC;

-- --------------------------------------------------------
-- 9. Staff activity — how many transactions per staff member
SELECT 
    CONCAT(s.first_name, ' ', s.last_name) AS staff_name,
    s.role,
    COUNT(br.borrowing_id) AS transactions_handled
FROM staff s
LEFT JOIN borrowings br ON s.staff_id = br.staff_id
GROUP BY s.staff_id, staff_name, s.role
ORDER BY transactions_handled DESC;

-- --------------------------------------------------------
-- 10. Search books by title or author keyword
-- (Replace '%Harry%' with any search term)
SELECT 
    b.title,
    CONCAT(a.first_name, ' ', a.last_name) AS author,
    c.category_name,
    b.publish_year
FROM books b
JOIN authors a    ON b.author_id = a.author_id
JOIN categories c ON b.category_id = c.category_id
WHERE b.title LIKE '%Harry%'
   OR a.first_name LIKE '%Harry%'
   OR a.last_name  LIKE '%Harry%';


-- ============================================================
--  SECTION 4: VIEWS (for convenience)
-- ============================================================

-- View: Available books at a glance
CREATE OR REPLACE VIEW available_books AS
SELECT 
    b.book_id,
    b.title,
    CONCAT(a.first_name, ' ', a.last_name) AS author,
    c.category_name,
    bc.copy_id,
    bc.shelf_location
FROM book_copies bc
JOIN books b      ON bc.book_id = b.book_id
JOIN authors a    ON b.author_id = a.author_id
JOIN categories c ON b.category_id = c.category_id
WHERE bc.status = 'available';

-- View: Overdue borrowings with fine info
CREATE OR REPLACE VIEW overdue_summary AS
SELECT 
    CONCAT(m.first_name, ' ', m.last_name) AS member_name,
    m.email,
    b.title,
    br.due_date,
    DATEDIFF(CURDATE(), br.due_date) AS days_overdue,
    COALESCE(f.fine_amount, 0)       AS fine_amount,
    f.is_paid
FROM borrowings br
JOIN members m     ON br.member_id = m.member_id
JOIN book_copies bc ON br.copy_id = bc.copy_id
JOIN books b       ON bc.book_id = b.book_id
LEFT JOIN fines f  ON f.borrowing_id = br.borrowing_id
WHERE br.status = 'overdue';
