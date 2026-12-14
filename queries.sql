-- Library Management System - practice queries
-- Run after schema.sql against the LibraryManagementSystemDB database.

-- 1. All books, cheapest first
SELECT bookId, bookPrice, bookStatus
FROM Books
ORDER BY bookPrice DESC;

-- 2. Members who live in a given city
SELECT memberId, firstName, lastName, city
FROM Member
WHERE city = 'Los Angeles';

-- 3. Books that are currently issued
SELECT bookId, bookPrice, bookStatus
FROM Books
WHERE bookStatus = 'Issued';

-- 4. Books with their author and publisher
SELECT
    Books.bookId,
    Books.bookPrice,
    Author.authorName,
    Publisher.publisherName
FROM Books
JOIN Author    ON Books.authorCode    = Author.authorCode
JOIN Publisher ON Books.publisherCode = Publisher.publisherCode;

-- 5. How many books each author has written
SELECT
    Author.authorName,
    COUNT(Books.bookId) AS totalBooks
FROM Author
JOIN Books ON Author.authorCode = Books.authorCode
GROUP BY Author.authorName;

-- 6. Libraries that hold more than 5 books
SELECT
    Library.libraryName,
    COUNT(Books.bookId) AS totalBooks
FROM Library
JOIN Books ON Library.libraryId = Books.libraryId
GROUP BY Library.libraryName
HAVING COUNT(Books.bookId) > 5;

-- 7. Members and how many books they have issued
SELECT
    Member.memberId,
    CONCAT(Member.firstName, ' ', Member.lastName) AS memberName,
    COUNT(IssueReceive.issueId) AS totalBooksIssued
FROM Member
JOIN IssueReceive ON Member.memberId = IssueReceive.memberId
GROUP BY Member.memberId, memberName;

-- 8. Employees who handled more than 2 book issues
SELECT
    Employee.empName,
    COUNT(IssueReceive.issueId) AS totalIssuesHandled
FROM Employee
JOIN IssueReceive ON Employee.empId = IssueReceive.empId
GROUP BY Employee.empId, Employee.empName
HAVING COUNT(IssueReceive.issueId) > 2;

-- 9. Each issued book with its member and dates
SELECT
    Books.bookId,
    Books.bookPrice,
    CONCAT(Member.firstName, ' ', Member.lastName) AS memberName,
    IssueReceive.issueDate,
    IssueReceive.returnDate
FROM Books
JOIN IssueReceive ON Books.bookId = IssueReceive.bookId
JOIN Member       ON IssueReceive.memberId = Member.memberId;

-- 10. Total value of books per publisher
SELECT
    Publisher.publisherName,
    SUM(Books.bookPrice) AS totalBookPrice
FROM Publisher
JOIN Books ON Publisher.publisherCode = Books.publisherCode
GROUP BY Publisher.publisherName;
