-- Insert Publishers
INSERT INTO Publisher (Name, Address) VALUES
('Penguin Books', 'New York'),
('HarperCollins', 'London'),
('Oxford Press', NULL);  -- Handling missing address with NULL

-- Insert Authors
INSERT INTO Author (Name, Bio) VALUES
('J.K. Rowling', 'British author of Harry Potter'),
('George Orwell', NULL),  -- Missing bio
('Jane Austen', 'English novelist');

-- Insert Books
INSERT INTO Book (Title, ISBN, Genre, PublisherID) VALUES
('1984', '9780451524935', 'Dystopian', 2),
('Harry Potter and the Sorcerer\'s Stone', '9780747532743', 'Fantasy', 1),
('Pride and Prejudice', '9780141439518', 'Romance', 3);

-- Insert Members
INSERT INTO Member (Name, Email, JoinDate) VALUES
('Alice', 'alice@example.com', '2023-01-10'),
('Bob', NULL, '2023-02-15'),  -- Missing email
('Charlie', 'charlie@example.com', '2023-03-01');

-- Insert Loans
INSERT INTO Loan (BookID, MemberID, LoanDate, ReturnDate) VALUES
(1, 1, '2023-03-01', '2023-03-15'),
(2, 2, '2023-03-05', NULL),  -- Book not yet returned
(3, 3, '2023-03-10', '2023-03-20');

-- Insert BookAuthor relationships
INSERT INTO BookAuthor (BookID, AuthorID) VALUES
(1, 2),
(2, 1),
(3, 3);

-- Update Member Email
UPDATE Member SET Email = 'bob@example.com' WHERE MemberID = 2;

-- Update Book Genre
UPDATE Book SET Genre = 'Classic Romance' WHERE BookID = 3;

-- Delete a Loan record
DELETE FROM Loan WHERE LoanID = 1;

-- Delete a Publisher with cascading effect
-- (Assumes ON DELETE CASCADE is set on Book.PublisherID)
DELETE FROM Publisher WHERE PublisherID = 3;