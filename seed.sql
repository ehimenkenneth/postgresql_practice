INSERT INTO authors (name) VALUES ('Chinua Achebe');
INSERT INTO authors (name) VALUES ('Wole Soyinka');
INSERT INTO authors (name) VALUES ('Buchi Emecheta');
INSERT INTO authors (name) VALUES ('Cyprian Ekwensi');
INSERT INTO authors (name) VALUES ('Chimamanda Ngozi Adichie');
INSERT INTO authors (name) VALUES ('Ben Okri');
INSERT INTO authors (name) VALUES ('Flora Nwapa');
INSERT INTO authors (name) VALUES ('Amos Tutola');
INSERT INTO authors (name) VALUES ('Nnedi Okorafor');

INSERT INTO books (author_id, title) VALUES  (1, 'Things Fall Apart');
INSERT INTO books (author_id, title) VALUES  (2, 'Death and the King''s Horseman');
INSERT INTO books (author_id, title) VALUES  (1, 'Arrow Of God');
INSERT INTO books (author_id, title) VALUES  (3, 'The Joys of Motherhood');
INSERT INTO books (author_id, title) VALUES  (4, 'Jaqua Nana');
INSERT INTO books (author_id, title) VALUES  (5, 'Half of a Yellow Sun');
INSERT INTO books (author_id, title) VALUES  (5, 'Americanah');
INSERT INTO books (author_id, title) VALUES  (7, 'Erufu');

INSERT INTO members (name) VALUES ('James');
INSERT INTO members (name) VALUES ('Bob');
INSERT INTO members (name) VALUES ('Alice');
INSERT INTO members (name) VALUES ('Jason');
INSERT INTO members (name) VALUES ('Harry');

INSERT INTO categories (name) VALUES ('Tragedy');
INSERT INTO categories (name) VALUES ('Drama');
INSERT INTO categories (name) VALUES ('Feminist Literary Fiction');
INSERT INTO categories (name) VALUES ('Social Fiction');
INSERT INTO categories (name) VALUES ('Historical War Fiction');
INSERT INTO categories (name) VALUES ('Science Fiction');

INSERT INTO book_categories (category_id, book_id) VALUES (1, 1);
INSERT INTO book_categories (category_id, book_id) VALUES (2, 1);
INSERT INTO book_categories (category_id, book_id) VALUES (3, 4);
INSERT INTO book_categories (category_id, book_id) VALUES (4, 5);
INSERT INTO book_categories (category_id, book_id) VALUES (5, 6);
INSERT INTO book_categories (category_id, book_id) VALUES (5, 7);

INSERT INTO loans (member_id, book_id, borrowed_at) VALUES (1, 1, '2026-01-12');
INSERT INTO loans (member_id, book_id, borrowed_at) VALUES (4, 2, '2026-01-12');
INSERT INTO loans (member_id, book_id, borrowed_at, returned_at) VALUES (2, 3,'2026-01-12' ,'2026-11-12');
INSERT INTO loans (member_id, book_id, borrowed_at, returned_at) VALUES (5, 5, '2026-01-12','2026-11-12');
