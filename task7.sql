-- Task 7: Creating and Using Views

-- 1. Simple View: Show all members in Bangalore
CREATE OR REPLACE VIEW MembersInBangalore AS
SELECT member_id, name, email, join_date
FROM librarydb.Members
WHERE city = 'Bangalore';

SELECT * FROM MembersInBangalore;

-- 2. Complex View: Show borrowed book details (Member name, Book title, Borrow date)
CREATE OR REPLACE VIEW BorrowedBookDetails AS
SELECT m.name AS member_name, b.title AS book_title, bb.borrow_date, bb.return_date
FROM librarydb.Members m
JOIN librarydb.BorrowedBooks bb ON m.member_id = bb.member_id
JOIN librarydb.Books b ON bb.book_id = b.book_id;

SELECT * FROM BorrowedBookDetails;

-- 3. Aggregated View: Count books borrowed by each member
CREATE OR REPLACE VIEW BorrowCountPerMember AS
SELECT m.name, COUNT(bb.book_id) AS total_borrowed
FROM librarydb.Members m
LEFT JOIN librarydb.BorrowedBooks bb ON m.member_id = bb.member_id
GROUP BY m.name;

SELECT * FROM BorrowCountPerMember;

-- 4. View with CHECK OPTION: Only Bangalore members can be inserted/updated
CREATE OR REPLACE VIEW BangaloreMembersOnly AS
SELECT member_id, name, city
FROM librarydb.Members
WHERE city = 'Bangalore'
WITH CHECK OPTION;

-- Example: Inserting into BangaloreMembersOnly (will fail if city is not Bangalore)
-- INSERT INTO BangaloreMembersOnly (member_id, name, city) VALUES (5, 'Test Name', 'Mumbai');

-- 5. Drop a View
-- DROP VIEW IF EXISTS MembersInBangalore;