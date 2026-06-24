-- Remove old tables if they exist
DROP TABLE IF EXISTS issued_books;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS books;

-- Create Books Table--
CREATE TABLE books(
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    book_title VARCHAR(100),
    book_author VARCHAR(100),
    quantity INT NOT NULL
);

-- Create Students Table--
CREATE TABLE students(
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    department VARCHAR(100),
    email VARCHAR(100)
);

-- Create Issued Books Table--
CREATE TABLE issued_books(
    issued_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    book_id INT,
    issued_date DATE,
    returned_date DATE,

    FOREIGN KEY(student_id)
    REFERENCES students(student_id),

    FOREIGN KEY(book_id)
    REFERENCES books(book_id)
);

-- Insert Books--
INSERT INTO books(book_title, book_author, quantity)
VALUES
('DATA SCIENCE', 'NARASHIMHA', 5),
('DSA', 'PRIYUSH', 12),
('ALGORITHMS', 'SARA', 23);

-- Insert Students--
INSERT INTO students(student_name, department, email)
VALUES
('tharun', 'cse', 'bantutharun4@gmail.com'),
('arjun', 'ee', 'arjun12@gmail.com'),
('vishnu', 'cse', 'vishnu123@gmail.com');

-- Issue a Book --
INSERT INTO issued_books(student_id, book_id, issued_date)
VALUES
(2, 2, CURDATE());

-- Reduce Quantity --
UPDATE books
SET quantity = quantity - 1
WHERE book_id = 1;

-- View All Books --
SELECT * FROM books;

-- View All Students --
SELECT * FROM students;

-- View All Issued Books --
SELECT * FROM issued_books;

-- Join Query--
SELECT
    s.student_name,
    b.book_title,
    i.issued_date
FROM students s
JOIN issued_books i
ON s.student_id = i.student_id
JOIN books b
ON b.book_id = i.book_id;


-- return a book--
UPDATE issued_books
SET returned_date=curdate()
WHERE issued_id=1;

-- updating the quantity after retrun the book --

UPDATE issued_books
SET quantity=quantity+1
WHERE book_id=1;

-- select the book what we want with the book title--
SELECT * 
FROM books 
WHERE book_title ="DSA";

-- showing the books--
SELECT * 
FROM books
WHERE quantity>0;

UPDATE books
SET book_title = 'OS',
book_author='lokesh',
quantity=12
WHERE book_id=5;


use library_management_system;
 
 SELECT DATABASE();
 
 DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    user_name VARCHAR(100) UNIQUE NOT NULL,
    user_password VARCHAR(100) NOT NULL
);

INSERT INTO users(user_name, user_password)
VALUES ('admin', 'admin123');

SELECT * FROM issued_books;

