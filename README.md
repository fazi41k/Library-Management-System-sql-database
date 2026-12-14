# Library Management System — SQL Database

A relational database design for a library: authors, publishers, vendors, libraries, books,
members, employees, admins and the issue/receive ledger. Built as a database-systems lab project;
the schema is normalised to third normal form and enforces its relationships with foreign keys.

Contents:

| File | What it is |
| --- | --- |
| `schema.sql` | Database, 9 tables, foreign keys, sample data and verification `SELECT`s |
| `queries.sql` | 10 practice queries: joins, aggregates, `GROUP BY … HAVING`, `CONCAT`, `SUM` |
| `Code and queries (LBS).docx` | Original lab write-up |
| `Project Report library management system.pdf` | Full project report |
| `WhatsApp Image ….jpeg` | ER diagram photo from the report |

## Schema

```
Author ─────┐
Publisher ──┼──< Books >── Library
Vendor >────┘

Member ──< IssueReceive >── Books
Employee ─┘
```

| Table | Purpose |
| --- | --- |
| `Author` | authorCode, name, subject, qualification |
| `Publisher` | publisherCode, name, country, contact |
| `Vendor` | vendorCode, contact, publisher (FK) |
| `Library` | libraryId, name, address, contact |
| `Admin` | adminId, name, contact |
| `Employee` | empId, name, designation, mobile |
| `Member` | memberId, name, address, city/state/pin, contact, member type |
| `Books` | bookId, price, status enum, author/publisher/library (FKs) |
| `IssueReceive` | issueId, issue/return dates, member/book/employee (FKs) |

## Run it

Any MySQL 8+ instance works. From a shell:

```bash
mysql -u root -p < schema.sql
mysql -u root -p LibraryManagementSystemDB < queries.sql
```

Or in MySQL Workbench: open `schema.sql`, execute all, then run the statements in `queries.sql`.

`schema.sql` drops and recreates `LibraryManagementSystemDB`, so it can be re-run without
duplicating rows. It then inserts one small dataset (2 authors, 2 publishers, 1 library,
2 books, 1 member, 1 employee, 1 issue) and selects from every table so you can see the data.

## Query highlights

- **Join across three tables** — books with author and publisher (#4), books with their borrower (#9)
- **Aggregation** — books per author (#5), issues per member (#7), issues per employee (#8)
- **`HAVING` filters on aggregates** — libraries with more than five books (#6), employees with
  more than two issues (#8)
- **String building** — `CONCAT` for member full names (#7, #9)

## Notes / next steps

- `Books` stores price directly; a real system would keep price history separate.
- No `BOOK` title column in the sample DDL — add `bookTitle` if you extend the design.
- Passwords and login tables are intentionally absent; this is a data-model lab, not a running
  application.
