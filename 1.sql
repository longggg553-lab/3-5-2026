CREATE DATABASE LibraryManagement;
USE LibraryManagement;

CREATE TABLE Book (
    BookID VARCHAR(10) PRIMARY KEY,
    Title VARCHAR(255),
    Author VARCHAR(100),
    PublishYear INT,
    Quantity INT
);

CREATE TABLE Reader (
    ReaderID VARCHAR(10) PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    Address VARCHAR(255)
);

CREATE TABLE Borrow_Card (
    CardID VARCHAR(10) PRIMARY KEY,
    ReaderID VARCHAR(10),
    BorrowDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (ReaderID) REFERENCES Reader(ReaderID)
);

CREATE TABLE Borrow_Detail (
    CardID VARCHAR(10),
    BookID VARCHAR(10),
    Status VARCHAR(50),
    BorrowDate DATE,
    PRIMARY KEY (CardID, BookID),
    FOREIGN KEY (CardID) REFERENCES Borrow_Card(CardID),
    FOREIGN KEY (BookID) REFERENCES Book(BookID)
);


DROP TABLE Borrow_Detail;

-- INSERT
INSERT INTO Book VALUES
('B1', 'Lap trinh SQL', 'Nguyen Van A', 2020, 10),
('B2', 'Python Co Ban', 'Tran Van B', 2018, 5),
('B3', 'Data Science', 'Le Van C', 2022, 7),
('B4', 'Machine Learning', 'Nguyen Nhat Anh', 2021, 6),
('B5', 'AI Co Ban', 'Jack London', 2019, 8);

INSERT INTO Reader VALUES
('R1', 'An', 'an@gmail.com', '0123', 'HCM'),
('R2', 'Binh', NULL, '0456', 'HN'),
('R3', 'Cuong', 'cuong@gmail.com', '0789', 'DN'),
('R4', 'Dung', NULL, '0111', 'HP'),
('R5', 'Huy', 'huy@gmail.com', '0222', 'CT');

INSERT INTO Borrow_Card VALUES
('C1', 'R1', '2022-01-01', '2022-01-10'),
('C2', 'R2', '2023-02-01', '2023-02-10'),
('C3', 'R3', '2024-03-01', '2024-03-10'),
('C4', 'R4', '2026-04-01', '2026-04-10'),
('C5', 'R5', '2026-05-01', '2026-05-10');

INSERT INTO Borrow_Detail VALUES
('C1', 'B1', 'Moi', '2022-01-01'),
('C2', 'B2', 'Cu', '2023-02-01'),
('C3', 'B3', 'Moi', '2024-03-01'),
('C4', 'B4', 'Cu', '2026-04-01'),
('C5', 'B5', 'Moi', '2026-05-01');

-- UPDATE
UPDATE Book
SET Quantity = Quantity + 5
WHERE Author = 'Nguyen Nhat Anh';

-- DELETE
DELETE FROM Reader
WHERE Email IS NULL;


SELECT * 
FROM Book
WHERE PublishYear BETWEEN 2015 AND 2023;


SELECT r.Name, bc.CardID
FROM Reader r
JOIN Borrow_Card bc ON r.ReaderID = bc.ReaderID
WHERE YEAR(bc.BorrowDate) = 2026;


SELECT b.Title
FROM Book b
JOIN Borrow_Detail bd ON b.BookID = bd.BookID
WHERE bd.CardID = 'PM001';


SELECT DISTINCT r.Name
FROM Reader r
JOIN Borrow_Card bc ON r.ReaderID = bc.ReaderID
JOIN Borrow_Detail bd ON bc.CardID = bd.CardID
JOIN Book b ON bd.BookID = b.BookID
WHERE b.Title LIKE '%Lap trinh SQL%';


SELECT bc.CardID, b.Title, bd.Status
FROM Borrow_Card bc
JOIN Borrow_Detail bd ON bc.CardID = bd.CardID
JOIN Book b ON bd.BookID = b.BookID
WHERE b.Author = 'Jack London';