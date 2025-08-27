
CREATE DATABASE LibraryDB;
GO
USE LibraryDB;
GO

-- Table: Authors
CREATE TABLE Authors (
    AuthorID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL
);

-- -----------Table: Publishers
CREATE TABLE Publishers (
    PublisherID INT IDENTITY(1,1) PRIMARY KEY,
    PublisherName VARCHAR(100) NOT NULL,
    ContactEmail VARCHAR(100)
);

-- --------------Table: Books
CREATE TABLE Books (
    BookID INT IDENTITY(1,1) PRIMARY KEY,
    Title VARCHAR(150) NOT NULL,
    AuthorID INT NOT NULL,
    PublisherID INT NULL,
    PublishedYear INT,  -- YEAR replaced with INT
    ISBN VARCHAR(20) UNIQUE,
    CopiesAvailable INT DEFAULT 0,
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID) ON DELETE CASCADE,
    FOREIGN KEY (PublisherID) REFERENCES Publishers(PublisherID) ON DELETE SET NULL
);

-- ----------Table: Members
CREATE TABLE Members (
    MemberID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(20),
    MembershipDate DATE DEFAULT CAST(GETDATE() AS DATE)
);

-- ----------Table: Loans
CREATE TABLE Loans (
    LoanID INT IDENTITY(1,1) PRIMARY KEY,
    BookID INT NOT NULL,
    MemberID INT NOT NULL,
    LoanDate DATE DEFAULT CAST(GETDATE() AS DATE),
    DueDate DATE NOT NULL,
    ReturnDate DATE NULL,
    FOREIGN KEY (BookID) REFERENCES Books(BookID) ON DELETE CASCADE,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID) ON DELETE CASCADE
);

-- ------Insert sample authors
INSERT INTO Authors (FirstName, LastName) VALUES
('George', 'Orwell'),
('J.K.', 'Rowling'),
('Mark', 'Twain');

-- --------Insert sample publishers
INSERT INTO Publishers (PublisherName, ContactEmail) VALUES
('Penguin Books', 'contact@penguin.com'),
('Bloomsbury', 'info@bloomsbury.com');

-- ------Insert sample books
INSERT INTO Books (Title, AuthorID, PublisherID, PublishedYear, ISBN, CopiesAvailable) VALUES
('1984', 1, 1, 1949, '9780451524935', 5),
('Harry Potter and the Sorcerer''s Stone', 2, 2, 1997, '9780747532699', 3),
('Adventures of Huckleberry Finn', 3, 1, 1884, '9780486280615', 4);

-- -------Insert sample members
INSERT INTO Members (FirstName, LastName, Email, Phone) VALUES
('Alice', 'Smith', 'alice@example.com', '123456789'),
('Bob', 'Johnson', 'bob@example.com', '987654321');

-- ---------Insert sample loans
INSERT INTO Loans (BookID, MemberID, DueDate) VALUES
(1, 1, '2025-08-20'),
(2, 2, '2025-08-22');

-- ----- Query: Find all overdue books
SELECT 
    L.LoanID,
    B.Title,
    M.FirstName,
    M.LastName,
    L.DueDate
FROM Loans L
JOIN Books B ON L.BookID = B.BookID
JOIN Members M ON L.MemberID = M.MemberID
WHERE L.ReturnDate IS NULL;
