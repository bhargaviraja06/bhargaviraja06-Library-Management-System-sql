CREATE DATABASE LibraryDB;
USE LibraryDB;

CREATE TABLE Authors (author_id INT PRIMARY KEY,name VARCHAR(100) NOT NULL);
CREATE TABLE Books (book_id INT PRIMARY KEY,title VARCHAR(150) NOT NULL,author_id INT,available BOOLEAN DEFAULT TRUE,FOREIGN KEY (author_id) REFERENCES Authors(author_id));


CREATE TABLE Members (member_id INT PRIMARY KEY,name VARCHAR(100) NOT NULL,email VARCHAR(100) UNIQUE);

CREATE TABLE Loans (loan_id INT PRIMARY KEY,member_id INT,book_id INT,loan_date DATE,due_date DATE,return_date DATE,FOREIGN KEY (member_id) REFERENCES Members(member_id),FOREIGN KEY (book_id) REFERENCES Books(book_id));

CREATE TABLE Categories (category_id INT PRIMARY KEY,category_name VARCHAR(100) NOT NULL UNIQUE);

CREATE TABLE Fines (fine_id INT PRIMARY KEY,loan_id INT,amount DECIMAL(6,2),status VARCHAR(20) DEFAULT 'Unpaid',FOREIGN KEY (loan_id) REFERENCES Loans(loan_id));


CREATE TABLE Publishers (publisher_id INT PRIMARY KEY,publisher_name VARCHAR(150) NOT NULL,contact_email VARCHAR(100));

CREATE TABLE Staff (staff_id INT PRIMARY KEY,name VARCHAR(100) NOT NULL,role VARCHAR(50),email VARCHAR(100) UNIQUE);

ALTER TABLE Books ADD COLUMN publisher_id INT;
ALTER TABLE Books ADD FOREIGN KEY (publisher_id) REFERENCES Publishers(publisher_id);




ALTER TABLE Authors ADD COLUMN birth_year INT;

INSERT INTO Authors (author_id, name, birth_year) VALUES (1, 'R.K. Narayan', 1906),(2, 'C. Rajagopalachari', 1878),(3, 'K. Shivaram Karanth', 1902),(4, 'M.T. Vasudevan Nair', 1933),(5, 'U.R. Ananthamurthy', 1932),(6, 'K. Satyamurthy', 1951),(7, 'A. Roy (Arundhati Roy)', 1961),(8, 'C. Bhagat (Chetan Bhagat)', 1974),(9, 'S. Murty (Sudha Murty)', 1950),(10, 'D. Pattanaik (Devdutt Pattanaik)', 1970),(11, 'S. Tharoor (Shashi Tharoor)', 1956),(12, 'V. Seth (Vikram Seth)', 1952);


INSERT INTO Books (book_id, title, author_id, available, publisher_id) VALUES(1, 'Malgudi Days', 1, TRUE, 1),(2,'Kalpana Chawla: A Biography', 2, TRUE, 2),(3, 'Chomana Dudi', 3, TRUE, 3),(4, 'Naalukettu', 4, TRUE, 4),(5, 'Samskara', 5, TRUE, 5),(6, 'Poems of K. Satyamurthy', 6, FALSE, 6),(7, 'The God of Small Things', 7, TRUE, 7),(8, 'Five Point Someone', 8, TRUE, 2),(9, 'Wise and Otherwise', 9,TRUE, 1),(10, 'My Gita', 10, TRUE, 5),(11, 'The Great Indian Novel', 11, TRUE, 3),(12, 'A Suitable Boy', 12, FALSE, 4);  



ALTER TABLE Members ADD COLUMN phone_number VARCHAR(15);


INSERT INTO Members (member_id, name, email, phone_number) VALUES (1, 'R. Bhargavi', 'r.bhargavi@example.com', '9876543210'),(2, 'S. Sai', 's.sai@example.com', '9876501234'),(3, 'K. Nirmala', 'k.nirmala@example.com', '9123456780'),(4, 'M. Anitha', 'm.anitha@example.com', '9876123456'),(5, 'P. Venkatesh', 'p.venkatesh@example.com', '9887654321'),(6, 'T. Lakshmi', 't.lakshmi@example.com', '9876234510'),(7, 'C. Pradeep', 'c.pradeep@example.com', '9123678901'),(8, 'A. Kavya', 'a.kavya@example.com', '9876540987'),(9, 'R. Manoj', 'r.manoj@example.com', '9876098765'),(10, 'S. Divya', 's.divya@example.com', '9123450987'),(11, 'K. Rohit', 'k.rohit@example.com', '9876509876'),(12, 'M. Preethi', 'm.preethi@example.com', '9887612345');


INSERT INTO Loans (loan_id, member_id, book_id, loan_date, due_date, return_date) VALUES(1, 1, 1, '2025-09-01', '2025-09-15', '2025-09-12'),(2, 2, 2, '2025-09-05', '2025-09-19', NULL),(3, 3, 3, '2025-08-25', '2025-09-08', '2025-09-06'),(4, 4, 4, '2025-09-10', '2025-09-24', NULL),(5, 5, 5, '2025-09-03', '2025-09-17', '2025-09-15'),(6, 6, 6, '2025-09-12', '2025-09-26', NULL),(7, 7, 7, '2025-08-30', '2025-09-13', '2025-09-12'),(8, 8, 8, '2025-09-08', '2025-09-22', NULL),(9, 9, 9, '2025-09-02', '2025-09-16', '2025-09-14'),(10, 10, 10, '2025-09-06', '2025-09-20', NULL),(11, 11, 11, '2025-09-04', '2025-09-18', '2025-09-17'),(12, 12, 12, '2025-09-09', '2025-09-23', NULL);


INSERT INTO Categories (category_id, category_name) VALUES(1, 'Fiction'),(2, 'Non-Fiction'),(3, 'Biography'),(4, 'Children'),(5, 'Mythology'),(6, 'History'),(7, 'Science Fiction'),(8, 'Poetry'),(9, 'Self-Help'),(10, 'Business'),(11, 'Philosophy'),(12, 'Mystery & Thriller');


INSERT INTO Fines (fine_id, loan_id, amount, status) VALUES(1, 2, 50.00, 'Unpaid'),(2, 4, 75.00, 'Unpaid'),(3, 6, 100.00, 'Unpaid'),(4, 8, 60.00, 'Unpaid'),(5, 10, 80.00, 'Unpaid'),(6, 12, 120.00, 'Unpaid'),(7, 1, 20.00, 'Paid'),(8, 3, 30.00, 'Paid'),(9, 5, 40.00, 'Paid'),(10, 7, 35.00, 'Paid'),(11, 9, 25.00, 'Paid'),(12, 11, 45.00, 'Paid');


INSERT INTO Publishers (publisher_id, publisher_name, contact_email) VALUES(1, 'Penguin Random House India', 'contact@penguin.in'),(2, 'Rupa Publications', 'info@rupa.co.in'),(3, 'HarperCollins India', 'support@harpercollins.in'),(4, 'Oxford University Press India', 'contact@oup.in'),(5, 'Westland Publications', 'info@westland.in'),(6, 'Jaico Publishing House', 'support@jaico.in'),(7, 'Hachette India', 'contact@hachette.in'),(8, 'Bloomsbury India', 'info@bloomsbury.in'),(9, 'Macmillan India', 'support@macmillan.in'),(10, 'Scholastic India', 'contact@scholastic.in'),(11, 'S. Chand Publishing', 'info@schand.in'),(12, 'Leadstart Publishing', 'support@leadstart.in');


INSERT INTO Staff (staff_id, name, role, email) VALUES(1, 'R. Bhargavi', 'Librarian', 'r.bhargavi@library.com'),(2, 'S. Sai', 'Assistant Librarian', 's.sai@library.com'),(3, 'K. Nirmala', 'Accountant', 'k.nirmala@library.com'),(4, 'M. Anitha', 'Cataloguer', 'm.anitha@library.com'),(5, 'P. Venkatesh', 'IT Support', 'p.venkatesh@library.com'),(6, 'T. Lakshmi', 'Archivist', 't.lakshmi@library.com'),(7, 'C. Pradeep', 'Security', 'c.pradeep@library.com'),(8, 'A. Kavya', 'Receptionist', 'a.kavya@library.com'),(9, 'R. Manoj', 'Maintenance', 'r.manoj@library.com'),(10, 'S. Divya', 'Assistant Librarian', 's.divya@library.com'),(11, 'K. Rohit', 'Cataloguer', 'k.rohit@library.com'),(12, 'M. Preethi', 'Librarian', 'm.preethi@library.com');


CREATE TABLE Book_Categories (book_id INT,category_id INT,PRIMARY KEY (book_id, category_id),FOREIGN KEY (book_id) REFERENCES Books(book_id),FOREIGN KEY (category_id) REFERENCES Categories(category_id));


INSERT INTO Book_Categories (book_id, category_id) VALUES (1, 1),(2, 3),(3, 1),(4, 1),(4, 6),(5, 1),(5, 5),(6, 8),(7, 1),(8, 1),(8, 9),(9, 2),(9, 3),(10, 5),(11, 1),(11, 6),(12, 1),(12, 6); 


UPDATE Books b
LEFT JOIN Loans l ON b.book_id = l.book_id
SET b.available = CASE
    WHEN l.return_date IS NULL THEN FALSE
    ELSE TRUE
END;



SELECT b.title, m.name AS member_name, l.loan_date, l.due_date
FROM Loans l
JOIN Books b ON l.book_id = b.book_id
JOIN Members m ON l.member_id = m.member_id
WHERE l.return_date IS NULL;


SELECT b.title, m.name AS member_name, l.due_date
FROM Loans l
JOIN Books b ON l.book_id = b.book_id
JOIN Members m ON l.member_id = m.member_id
WHERE l.return_date IS NULL AND l.due_date < CURDATE();

SELECT m.name AS member_name, b.title, l.loan_date, l.return_date
FROM Loans l
JOIN Books b ON l.book_id = b.book_id
JOIN Members m ON l.member_id = m.member_id
WHERE m.member_id = 1;


SELECT m.name, SUM(f.amount) AS total_fines
FROM Fines f
JOIN Loans l ON f.loan_id = l.loan_id
JOIN Members m ON l.member_id = m.member_id
GROUP BY m.name;

CREATE VIEW CurrentlyBorrowedBooks AS
SELECT b.title, m.name AS member_name, l.loan_date, l.due_date
FROM Loans l
JOIN Books b ON l.book_id = b.book_id
JOIN Members m ON l.member_id = m.member_id
WHERE l.return_date IS NULL;


CREATE VIEW OverdueBooks AS
SELECT b.title, m.name AS member_name, l.due_date
FROM Loans l
JOIN Books b ON l.book_id = b.book_id
JOIN Members m ON l.member_id = m.member_id
WHERE l.return_date IS NULL AND l.due_date < CURDATE();



DELIMITER ;
SELECT c.category_name, b.title
FROM Book_Categories bc
JOIN Books b ON bc.book_id = b.book_id
JOIN Categories c ON bc.category_id = c.category_id
ORDER BY c.category_name;


SELECT m.name, m.email
FROM Members m
LEFT JOIN Loans l ON m.member_id = l.member_id
WHERE l.loan_id IS NULL;


SELECT b.title, COUNT(l.loan_id) AS times_borrowed
FROM Loans l
JOIN Books b ON l.book_id = b.book_id
GROUP BY b.title
ORDER BY times_borrowed DESC;

SELECT m.name, SUM(f.amount) AS total_fines
FROM Fines f
JOIN Loans l ON f.loan_id = l.loan_id
JOIN Members m ON l.member_id = m.member_id
GROUP BY m.name
ORDER BY total_fines DESC;


SELECT b.title, b.available
FROM Books b
WHERE b.available = TRUE;

SELECT b.title
FROM Books b
LEFT JOIN Loans l ON b.book_id = l.book_id
WHERE l.loan_id IS NULL;


SELECT m.name AS member_name, b.title, l.loan_date, l.due_date
FROM Loans l
JOIN Books b ON l.book_id = b.book_id
JOIN Members m ON l.member_id = m.member_id
WHERE l.loan_date BETWEEN '2025-09-01' AND '2025-09-10';


SELECT b.title, p.publisher_name
FROM Books b
JOIN Publishers p ON b.publisher_id = p.publisher_id;


SELECT role, COUNT(*) AS staff_count
FROM Staff
GROUP BY role;


SELECT m.name, COUNT(l.loan_id) AS total_loans
FROM Members m
JOIN Loans l ON m.member_id = l.member_id
GROUP BY m.name
ORDER BY total_loans DESC;

SELECT status, COUNT(*) AS count, SUM(amount) AS total_amount
FROM Fines
GROUP BY status;

DELIMITER //
CREATE TRIGGER BookLoaned
AFTER INSERT ON Loans
FOR EACH ROW
BEGIN
UPDATE Books
SET available = FALSE
WHERE book_id = NEW.book_id;
END;
//


DELIMITER ;
DELIMITER //
CREATE TRIGGER BookReturned
AFTER UPDATE ON Loans
FOR EACH ROW
BEGIN
IF NEW.return_date IS NOT NULL THEN
UPDATE Books
SET available = TRUE
WHERE book_id = NEW.book_id;
END IF;
END;
//


DELIMITER ;
DELIMITER //
CREATE TRIGGER AutoFine
AFTER UPDATE ON Loans
FOR EACH ROW
BEGIN
IF NEW.return_date > NEW.due_date THEN
INSERT INTO Fines (loan_id, amount, status)
VALUES (NEW.loan_id, DATEDIFF(NEW.return_date, NEW.due_date) * 10, 'Unpaid');
END IF;
END;
//

DELIMITER ;
DELIMITER //
CREATE PROCEDURE IssueBook(IN member INT, IN book INT, IN loanDate DATE, IN dueDate DATE)
BEGIN
DECLARE available_flag BOOLEAN;
SELECT available INTO available_flag
FROM Books
WHERE book_id = book;
IF available_flag = TRUE THEN
INSERT INTO Loans (member_id, book_id, loan_date, due_date, return_date)
VALUES (member, book, loanDate, dueDate, NULL);
ELSE
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Book is not available';
END IF;
END;
//

DELIMITER ;





