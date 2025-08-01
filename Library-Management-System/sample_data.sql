INSERT INTO Books VALUES
(1, 'The Hobbit', 'J.R.R. Tolkien', 5, 2),
(2, '1984', 'George Orwell', 3, 1),
(3, 'Harry Potter', 'J.K. Rowling', 4, 0);

INSERT INTO Students VALUES 
(101, 'Alice', '10th'),
(102, 'Bob', '9th'),
(103, 'Charlie', '10th');

INSERT INTO BorrowRecords VALUES 
(1, 101, 1, '2025-06-01', NULL),
(2, 102, 3, '2025-06-02', NULL),
(3, 103, 2, '2025-05-20', '2025-06-01');
