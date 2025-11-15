/*
--------------------------------
-- Database: library_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS Books (
    book_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    author TEXT,
    isbn TEXT,
    status TEXT -- e.g., Available, Loaned
);

CREATE TABLE IF NOT EXISTS Members (
    member_id INTEGER PRIMARY KEY,
    m_name TEXT NOT NULL,
    m_email TEXT,
    join_date DATE
);

CREATE TABLE IF NOT EXISTS Loans (
    loan_id INTEGER PRIMARY KEY,
    book_id INTEGER,
    member_id INTEGER,
    loan_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);


-- SQL INSERT Statements for library_db
-- Total: 20 Inserts

-- Populate Books (10)
INSERT INTO Books (book_id, title, author, isbn, status) VALUES (101, 'Deyal', 'Humayun Ahmed', '9789845020192', 'Available');
INSERT INTO Books (book_id, title, author, isbn, status) VALUES (102, 'Misir Ali', 'Humayun Ahmed', '9789848765031', 'Loaned');
INSERT INTO Books (book_id, title, author, isbn, status) VALUES (103, 'Gitanjali', 'Rabindranath Tagore', '9780141183665', 'Available');
INSERT INTO Books (book_id, title, author, isbn, status) VALUES (104, 'The Alchemist', 'Paulo Coelho', '9780061122415', 'Available');
INSERT INTO Books (book_id, title, author, isbn, status) VALUES (105, '1984', 'George Orwell', '9780451524935', 'Loaned');
INSERT INTO Books (book_id, title, author, isbn, status) VALUES (106, 'Himu', 'Humayun Ahmed', '9789844140087', 'Available');
INSERT INTO Books (book_id, title, author, isbn, status) VALUES (107, 'Shesher Kabita', 'Rabindranath Tagore', '9789387818318', 'Available');
INSERT INTO Books (book_id, title, author, isbn, status) VALUES (108, 'Padma Nadir Majhi', 'Manik Bandopadhyay', '9788129114668', 'Available');
INSERT INTO Books (book_id, title, author, isbn, status) VALUES (109, 'Unloaned Book', 'Test Author', '1111111111111', 'Available'); -- For nested query
INSERT INTO Books (book_id, title, author, isbn, status) VALUES (110, 'Test Book', 'Test Author', '2222222222222', 'Available'); -- For DELETE

-- Populate Members (6)
INSERT INTO Members (member_id, m_name, m_email, join_date) VALUES (1, 'Rahim', 'rahim@gmail.com', '2023-05-10');
INSERT INTO Members (member_id, m_name, m_email, join_date) VALUES (2, 'Rahima', 'rahima@yahoo.com', '2023-11-20');
INSERT INTO Members (member_id, m_name, m_email, join_date) VALUES (3, 'Karim', 'karim@ruet.ac.bd', '2024-01-15');
INSERT INTO Members (member_id, m_name, m_email, join_date) VALUES (4, 'Laila', 'laila@gmail.com', '2024-03-05');
INSERT INTO Members (member_id, m_name, m_email, join_date) VALUES (5, 'Inactive Member', 'inactive@gmail.com', '2023-01-01'); -- For nested query
INSERT INTO Members (member_id, m_name, m_email, join_date) VALUES (6, 'Test Member', 'test@gmail.com', '2023-02-02'); -- For DELETE

-- Populate Loans (4)
INSERT INTO Loans (loan_id, book_id, member_id, loan_date, return_date) VALUES (501, 102, 1, '2025-10-01', NULL);
INSERT INTO Loans (loan_id, book_id, member_id, loan_date, return_date) VALUES (502, 105, 2, '2025-10-05', NULL);
INSERT INTO Loans (loan_id, book_id, member_id, loan_date, return_date) VALUES (503, 101, 1, '2025-09-15', '2025-09-30');
INSERT INTO Loans (loan_id, book_id, member_id, loan_date, return_date) VALUES (504, 103, 3, '2025-09-20', '2025-10-05');
