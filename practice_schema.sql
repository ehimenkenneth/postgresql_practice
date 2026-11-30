DROP TABLE IF EXISTS loans;
DROP TABLE IF EXISTS book_categories;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS members;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS authors;

CREATE TABLE Authors(
	id SERIAL NOT NULL PRIMARY KEY,
	name TEXT NOT NULL);

CREATE TABLE Books(
	id SERIAL NOT NULL PRIMARY KEY,
	author_id INTEGER NOT NULL REFERENCES authors(id),
	title TEXT NOT NULL,	
	UNIQUE(title, author_id) );

CREATE TABLE Members(
	id SERIAL NOT NULL PRIMARY KEY,
	name TEXT NOT NULL );

CREATE TABLE Categories(
	id SERIAL NOT NULL PRIMARY KEY,
	name TEXT NOT NULL UNIQUE );

CREATE TABLE Book_categories(
	category_id INTEGER NOT NULL REFERENCES categories(id),
	book_id INTEGER NOT NULL REFERENCES books(id),
	PRIMARY KEY(category_id, book_id) );

CREATE TABLE Loans(
	id SERIAL PRIMARY KEY,
	member_id INTEGER NOT NULL REFERENCES members(id),
	book_id INTEGER NOT NULL REFERENCES books(id),
	borrowed_at DATE NOT NULL,
	returned_at DATE,
	CHECK (returned_at IS NULL OR returned_at >= borrowed_at)
);
