-- Library Management System - schema and sample data (MySQL 8+)
-- Safe to re-run: it drops and recreates the demo database.
--   mysql -u root -p < schema.sql

DROP DATABASE IF EXISTS LibraryManagementSystemDB;
CREATE DATABASE LibraryManagementSystemDB;
USE LibraryManagementSystemDB;

-- Create the Author table
CREATE TABLE IF NOT EXISTS Author (
    authorCode INT AUTO_INCREMENT PRIMARY KEY,
    authorName VARCHAR(100) NOT NULL,
    authorSubject VARCHAR(100),
    authorQualification VARCHAR(100)
);

-- Create the Publisher table
CREATE TABLE IF NOT EXISTS Publisher (
    publisherCode INT AUTO_INCREMENT PRIMARY KEY,
    publisherName VARCHAR(100) NOT NULL,
    publisherCountry VARCHAR(100),
    contactNo VARCHAR(15)
);

-- Create the Vendor table
CREATE TABLE IF NOT EXISTS Vendor (
    vendorCode INT AUTO_INCREMENT PRIMARY KEY,
    contactNo VARCHAR(15),
    publisherCode INT,
    FOREIGN KEY (publisherCode) REFERENCES Publisher(publisherCode)
);

-- Create the Library table
CREATE TABLE IF NOT EXISTS Library (
    libraryId INT AUTO_INCREMENT PRIMARY KEY,
    libraryName VARCHAR(100) NOT NULL,
    libraryAddress TEXT,
    contactNo VARCHAR(15)
);

-- Create the Admin table
CREATE TABLE IF NOT EXISTS Admin (
    adminId INT AUTO_INCREMENT PRIMARY KEY,
    adminName VARCHAR(100) NOT NULL,
    contactNo VARCHAR(15)
);

-- Create the Employee table
CREATE TABLE IF NOT EXISTS Employee (
    empId INT AUTO_INCREMENT PRIMARY KEY,
    empName VARCHAR(100) NOT NULL,
    designation VARCHAR(50),
    mobileNo VARCHAR(15)
);

-- Create the Member table
CREATE TABLE IF NOT EXISTS Member (
    memberId INT AUTO_INCREMENT PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50),
    address TEXT,
    city VARCHAR(50),
    state VARCHAR(50),
    pinCode VARCHAR(10),
    contactNo VARCHAR(15),
    memberType VARCHAR(50)
);

-- Create the Books table
CREATE TABLE IF NOT EXISTS Books (
    bookId INT AUTO_INCREMENT PRIMARY KEY,
    bookPrice DECIMAL(10, 2),
    bookStatus ENUM('Available', 'Issued', 'Reserved'),
    authorCode INT,
    publisherCode INT,
    libraryId INT,
    FOREIGN KEY (authorCode) REFERENCES Author(authorCode),
    FOREIGN KEY (publisherCode) REFERENCES Publisher(publisherCode),
    FOREIGN KEY (libraryId) REFERENCES Library(libraryId)
);

-- Create the Issue/Receive table
CREATE TABLE IF NOT EXISTS IssueReceive (
    issueId INT AUTO_INCREMENT PRIMARY KEY,
    issueDate DATE NOT NULL,
    returnDate DATE,
    memberId INT,
    bookId INT,
    empId INT,
    FOREIGN KEY (memberId) REFERENCES Member(memberId),
    FOREIGN KEY (bookId) REFERENCES Books(bookId),
    FOREIGN KEY (empId) REFERENCES Employee(empId)
);

-- Establish relationships
-- Publisher publishes Books
-- Library has Books
-- Admin manages Library
-- Employee adds Members
-- Member sends Request

-- Insert sample data
INSERT INTO Author (authorName, authorSubject, authorQualification)
VALUES
('J.K. Rowling', 'Fantasy', 'BA in Literature'),
('George Orwell', 'Dystopian', 'MA in Literature');

INSERT INTO Publisher (publisherName, publisherCountry, contactNo)
VALUES
('Bloomsbury', 'UK', '1234567890'),
('Penguin', 'USA', '0987654321');

INSERT INTO Library (libraryName, libraryAddress, contactNo)
VALUES
('City Library', '123 Main Street, New York', '555-1234');

INSERT INTO Admin (adminName, contactNo)
VALUES
('John Doe', '111-2222');

INSERT INTO Employee (empName, designation, mobileNo)
VALUES
('Alice Johnson', 'Librarian', '444-5555');

INSERT INTO Member (firstName, lastName, address, city, state, pinCode, contactNo, memberType)
VALUES
('Bob', 'Smith', '456 Elm Street', 'Los Angeles', 'CA', '90001', '555-6789', 'Student');

INSERT INTO Books (bookPrice, bookStatus, authorCode, publisherCode, libraryId)
VALUES
(19.99, 'Available', 1, 1, 1),
(9.99, 'Issued', 2, 2, 1);

INSERT INTO IssueReceive (issueDate, returnDate, memberId, bookId, empId)
VALUES
('2025-01-01', '2025-01-15', 1, 2, 1);

-- Select data to verify
SELECT * FROM Author;
SELECT * FROM Publisher;
SELECT * FROM Library;
SELECT * FROM Admin;
SELECT * FROM Employee;
SELECT * FROM Member;
SELECT * FROM Books;
SELECT * FROM IssueReceive;
