-- List all borrowed books 
SELECT s.name AS student_name, b.title AS book_title, br.borrow_date FROM borrowrecords br
JOIN Students s ON br.student_id = s.student_id
JOIN Books b ON br.books_id = b.books_id
WHERE br.return_date IS NULL;

-- Check overdue books 
SELECT s.name, b.title, br.borrow_date
FROM BorrowRecords br
JOIN Students s ON br.student_id = s.student_id
JOIN Books b ON br.books_id = b.books_id
WHERE br.return_date IS NULL
  AND DATEDIFF(CURDATE(), br.borrow_date) > 14;
  
-- Count total issued books
SELECT COUNT(*) AS total_issued_books
FROM BorrowRecords
WHERE return_date IS NULL;

-- Find books by a particular author
SELECT * FROM Books
WHERE author = 'J.K. Rowling';