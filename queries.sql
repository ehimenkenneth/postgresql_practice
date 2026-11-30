-- this will return the author_name and the numer of books writen by the author
SELECT authors.name, COUNT(books.title) AS number_of_book
FROM authors
INNER JOIN books 
	ON authors.id  = books.author_id
GROUP BY authors.name
ORDER BY authors.name DESC
LIMIT 5
OFFSET 1
;
-- returns a table with names of authors who have no book in library
SELECT authors.name, books.title
FROM authors
LEFT JOIN books
	ON authors.id = books.author_id
WHERE books.title IS NULL;
--this query returns a table that groups members and the number of books borrowed 
SELECT members.name, COUNT(books.title) AS num_books_borrowed, loans.borrowed_at, loans.returned_at, books.title
FROM books
INNER JOIN loans
	ON books.id = loans.book_id
INNER JOIN members
	ON members.id = loans.member_id
GROUP BY members.name, loans.borrowed_at, loans.returned_at, books.title
ORDER BY books.title
LIMIT 2
OFFSET 1
;
--return member that have not borrowed a books
SELECT members.name, loans.borrowed_at AS books_borrowed
FROM members
LEFT JOIN loans
	ON members.id = loans.member_id
WHERE loans.borrowed_at IS NULL
;
--name of authors that starts with 'c' and have writen books
SELECT DISTINCT authors.name, authors.id AS author_id
FROM authors
INNER JOIN books
	ON authors.id = books.author_id
WHERE authors.name ILIKE 'c%';
--joined three table and return a combined table that shows book and category that books is in
SELECT books.title, book_categories.category_id, categories.name 
FROM book_categories
LEFT JOIN books
	ON book_categories.book_id = books.id
LEFT JOIN categories
	ON book_categories.category_id = categories.id
;
--like the former but returns a table with categories that have no books
SELECT books.title, book_categories.category_id, categories.name 
FROM books
LEFT JOIN book_categories
        ON book_categories.book_id = books.id
LEFT JOIN categories
        ON book_categories.category_id = categories.id
WHERE categories.name IS NULL
;
--returns a table and the number of books in that category
SELECT categories.name, COUNT(books.title)
FROM books
INNER JOIN book_categories
	ON books.id = book_categories.book_id
LEFT JOIN categories
	ON book_categories.category_id = categories.id
GROUP BY categories.name
HAVING COUNT(books.title) >= 2
;
--update loans records
BEGIN;

UPDATE loans
SET returned_at = '2026-03-12'
WHERE id = 1;

SELECT member_id, returned_at
FROM loans
WHERE member_id =1;

ROLLBACK;
