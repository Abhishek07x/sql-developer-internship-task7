# Task_7 Sql views

# Elevate_lab_task7
Demonstrate the creation, usage, and management of SQL views using the Library Management System database.

## Tools Used
- MySQL Workbench

## Tables Involved
- **Members** — Stores member details.
- **Books** — Stores book details.
- **BorrowedBooks** — Stores borrowing records with references to Members and Books.

---

## Queries Performed

**1. Simple View – Members in Bangalore

CREATE OR REPLACE VIEW MembersInBangalore AS
SELECT member_id, name, email, join_date
FROM librarydb.Members
WHERE city = 'Bangalore';

SELECT * FROM MembersInBangalore;
2. Complex View – Borrowed Book Details

sql
Copy
Edit
CREATE OR REPLACE VIEW BorrowedBookDetails AS
SELECT m.name AS member_name, b.title AS book_title, bb.borrow_date, bb.return_date
FROM librarydb.Members m
JOIN librarydb.BorrowedBooks bb ON m.member_id = bb.member_id
JOIN librarydb.Books b ON bb.book_id = b.book_id;

SELECT * FROM BorrowedBookDetails;
3. Aggregated View – Books Borrowed Per Member

sql
Copy
Edit
CREATE OR REPLACE VIEW BorrowCountPerMember AS
SELECT m.name, COUNT(bb.book_id) AS total_borrowed
FROM librarydb.Members m
LEFT JOIN librarydb.BorrowedBooks bb ON m.member_id = bb.member_id
GROUP BY m.name;

SELECT * FROM BorrowCountPerMember;
4. View with CHECK OPTION

sql
Copy
Edit
CREATE OR REPLACE VIEW BangaloreMembersOnly AS
SELECT member_id, name, city
FROM librarydb.Members
WHERE city = 'Bangalore'
WITH CHECK OPTION;
This ensures that any insert/update through the view must meet the view's condition.

5. Dropping a View

sql
Copy
Edit
DROP VIEW IF EXISTS MembersInBangalore; **

THANK YOU
