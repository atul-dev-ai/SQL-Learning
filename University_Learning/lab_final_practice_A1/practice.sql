-- Active: 1787999216968@@127.0.0.1@3306@DIU_Library_Final

CREATE DATABASE DIU_Library_Final;

CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    membership_type VARCHAR(20),
    fine_amount DECIMAL(10, 2)
);

CREATE TABLE books (
    book_id VARCHAR(10) PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    category VARCHAR(30),
    price DECIMAL(10, 2),
    copies INT
);

CREATE TABLE borrow_records (
    borrow_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT,
    book_id VARCHAR(10),
    status VARCHAR(20),
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id)
);
ALTER TABLE borrow_records ADD COLUMN borrow_date DATE;

INSERT INTO `Members` (member_name, department, membership_type, fine_amount)
VALUES
('Tanvir', 'CIS', 'Student', 150.00),
('Afsana', 'CIS', 'Student', 0.00),
('Nadia', 'CIS', 'Faculty', 50.00),
('Sabbir', 'BBA', 'Student', 200.00),
('Mahmud', 'CSE', 'Faculty', 300.00);

INSERT INTO books (book_id, title, category, price, copies)
VALUES
('B101', 'Database Management System', 'Tech', 850.00, 4),
('B102', 'Data Mining', 'Tech', 950.00, 2),
('B103', 'Business Ethics', 'Business', 500.00, 5),
('B104', 'Algorithm Design', 'Tech', 1200.00, 3),
('B105', 'English Gramar', 'Language', 400.00, 6);

INSERT INTO borrow_records (member_id, book_id, status, borrow_date)
VALUES
(1, 'B101', 'Returned', '2026-12-15'),
(2, 'B102', 'Borrowed', '2026-12-16'),
(3, 'B103', 'Returned', '2026-12-15'),
(4, 'B104', 'Borrowed', '2026-12-17');

SELECT * FROM `Members`;

SELECT member_id, member_name, department, fine_amount
FROM `Members`
WHERE department IN ('CIS', 'BBA')
    OR fine_amount > 150;

SELECT category, 
    COUNT(*) as total_books, 
    ROUND(AVG(price), 2) AS average_price
FROM books
GROUP BY category
HAVING COUNT(*) > 1;

SELECT MAX(price) as highest
FROM books
WHERE price < (SELECT MAX(price) FROM books);

SELECT DISTINCT price
FROM books
ORDER BY price DESC
LIMIT 1 OFFSET 1;

SELECT book_id, title, category, price
FROM books
WHERE title LIKE 'Data%';

SELECT member_id, member_name, fine_amount
FROM `Members`
WHERE fine_amount NOT BETWEEN 50 AND 200;

UPDATE books
SET price = price + 100
WHERE category = 'Tech';

SELECT m.member_name, b.title, br.status
FROM `Members` AS m 
INNER JOIN borrow_records AS br ON m.member_id = br.member_id
INNER JOIN books AS b ON br.book_id = b.book_id
WHERE br.status = 'Borrowed';

SELECT m.member_id, m.member_name
FROM `Members` AS m
LEFT JOIN borrow_records AS br ON m.member_id = br.member_id
WHERE br.borrow_id IS NULL;

SELECT member_id, member_name, fine_amount
FROM `Members`
WHERE fine_amount > (SELECT AVG(fine_amount) FROM `Members`);

SELECT MAX(fine_amount)
FROM `Members`
WHERE fine_amount < (SELECT MAX(fine_amount) FROM `Members`);

SELECT DISTINCT fine_amount
FROM `Members`
ORDER BY fine_amount DESC
LIMIT 1 OFFSET 1;

SELECT member_id, member_name
FROM `Members`
WHERE member_id IN (SELECT member_id FROM borrow_records);

SELECT department,
    COUNT(*) AS total_members,
    SUM(fine_amount) as total_fine
FROM `Members`
GROUP BY department
HAVING COUNT(*) =1;

SELECT member_id,
    COUNT(*) as total_borrows
FROM borrow_records
GROUP BY borrow_id
HAVING COUNT(*) <= 1;

-- inner join
SELECT m.member_id, br.book_id, br.borrow_date
FROM `Members` AS m
INNER JOIN borrow_records AS br 
ON m.member_id = br.member_id;

-- left join
SELECT m.member_name, br.book_id
FROM `Members` AS m
LEFT JOIN borrow_records AS br 
ON m.member_id = br.member_id;

SELECT m.member_id, m.member_name, br.book_id
FROM `Members` AS m 
LEFT JOIN borrow_records AS br 
ON m.member_id = br.member_id
WHERE br.borrow_id IS NULL;

-- right join
SELECT br.borrow_id, b.book_id, b.title
FROM borrow_records AS br 
RIGHT JOIN books as b 
ON br.book_id = b.book_id;

SELECT b.book_id, b.title
FROM borrow_records as br 
RIGHT JOIN books as b 
ON br.book_id = b.book_id
WHERE br.book_id IS NULL;

SELECT br.borrow_id, b.title, br.status
FROM borrow_records AS br 
INNER JOIN books AS b 
ON br.book_id = b.book_id;

SELECT m.member_name, m.department, b.title, br.status
FROM `Members` AS m 
INNER JOIN borrow_records AS br 
ON m.member_id = br.member_id
INNER JOIN books as b ON br.book_id = b.book_id
WHERE br.status = 'Returned';

SELECT m.member_id, br.book_id, br.borrow_date, br.status
FROM `Members` as m
LEFT JOIN borrow_records as br 
ON m.member_id = br.member_id