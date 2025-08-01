CREATE DATABASE library_management;
USE library_management;

CREATE TABLE Books (
     books_id INT PRIMARY KEY,
     title VARCHAR(100),
     author VARCHAR(100),
     total_copies INT,
     available_copies INT
);

CREATE TABLE Students (
     student_id INT PRIMARY KEY,
     name VARCHAR(100),
     grade VARCHAR(10)
);

CREATE TABLE BorrowRecords (
     record_id INT PRIMARY KEY,
     student_id INT,
     books_id INT,
     borrow_date DATE,
     return_date DATE,
     FOREIGN KEY (student_id) REFERENCES Students(student_id),
     FOREIGN KEY (books_id) REFERENCES Books(books_id)
);
