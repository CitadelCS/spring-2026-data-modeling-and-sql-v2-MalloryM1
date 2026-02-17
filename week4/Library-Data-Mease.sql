-- Publisher Data --
INSERT INTO library.publisher(publisher_name, address, phone)
VALUES ('Mary Sue', '123 Yellow Brick Rd', '123-456-7890');

INSERT INTO library.publisher(publisher_name, address, phone)
VALUES ('John Smith', '321 Red Brick Rd', '098-765-4321');

INSERT INTO library.publisher(publisher_name, address, phone)
VALUES ('Lightning McQueen', '95 Piston Cup Cr', '800-000-0000');


-- Borrower Data --
INSERT INTO library.borrower(card_no, name, address, phone)
VALUES (DEFAULT, 'Buzz Lightyear', '101 Infinity Dr', '333-333-3333');

INSERT INTO library.borrower(card_no, name, address, phone)
VALUES (DEFAULT, 'Bo Peep', '20 Farm Ln', '222-222-2222');

INSERT INTO library.borrower(card_no, name, address, phone)
VALUES (DEFAULT, 'Sheriff Woody', '20 Farm Ln', '444-444-4444');


-- Library Branch Data --
INSERT INTO library.library_branch(branch_id, branch_name, branch_address)
VALUES (DEFAULT, 'Charleston Branch', '100 Calhoun St');

INSERT INTO library.library_branch(branch_id, branch_name, branch_address)
VALUES (DEFAULT, 'North Charleston Branch', '100 Rivers Ave');

INSERT INTO library.library_branch(branch_id, branch_name, branch_address)
VALUES (DEFAULT, 'James Island Branch', '100 Folly Rd');


-- Book Data --
INSERT INTO library.book(book_id, title, publisher_name)
VALUES (DEFAULT, 'Best Recipes for Late Nights', 'Mary Sue');

INSERT INTO library.book(book_id, title, publisher_name)
VALUES (DEFAULT, 'Danny DeVito: a Living Legend', 'John Smith');

INSERT INTO library.book(book_id, title, publisher_name)
VALUES (DEFAULT, 'Wordle the Novel', 'Lightning McQueen');


-- Book Authors Data --
INSERT INTO library.book_authors(book_id, authors_name)
VALUES (1, 'Betty White');

INSERT INTO library.book_authors(book_id, authors_name)
VALUES (2, 'Danny DeVito');

INSERT INTO library.book_authors(book_id, authors_name)
VALUES (3, 'New York Times');


-- Book Copies Data --
INSERT INTO library.book_copies(book_id, branch_id, no_of_copies)
VALUES (1, 1, 10);

INSERT INTO library.book_copies(book_id, branch_id, no_of_copies)
VALUES (3, 2, 3);

INSERT INTO library.book_copies(book_id, branch_id, no_of_copies)
VALUES (2, 3, 1);

-- Book Loans Data --
INSERT INTO library.book_loans(book_id, branch_id, card_no, date_out, due_date)
VALUES (1, 1, 1, '2026-02-15', '2026-02-25');

INSERT INTO library.book_loans(book_id, branch_id, card_no, date_out, due_date)
VALUES (2, 2, 2, '2026-02-10', '2026-02-20');

INSERT INTO library.book_loans(book_id, branch_id, card_no, date_out, due_date)
VALUES (3, 3, 3, '2026-02-12', '2026-02-22');
