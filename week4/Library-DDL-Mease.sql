CREATE SCHEMA IF NOT EXISTS library;
DROP TABLE IF EXISTS
    library.book,
    library.book_authors,
    library.library_branch,
    library.publisher,
    library.book_copies,
    library.book_loans;
CREATE TABLE IF NOT EXISTS library.book(
    book_id serial PRIMARY KEY,
    title VARCHAR(225) NOT NULL,
    publisher_name VARCHAR(225),
    FOREIGN KEY (publisher_name)
        references library.publisher(publisher_name)
        ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS library.book_authors(
    book_id serial NOT NULL ,
    authors_name VARCHAR(225),
    PRIMARY KEY (book_id, authors_name),
    FOREIGN KEY (book_id)
        REFERENCES library.book(book_id)
        ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS library.publisher(
    publisher_name VARCHAR(225) PRIMARY KEY,
    address VARCHAR(225),
    phone VARCHAR(14)

);
CREATE TABLE IF NOT EXISTS library.book_copies(
    book_id serial NOT NULL,
    branch_id serial NOT NULL,
    no_of_copies integer,
    PRIMARY KEY (book_id, branch_id),
    FOREIGN KEY (book_id)
        REFERENCES library.book(book_id)
        ON DELETE CASCADE,
    FOREIGN KEY (branch_id)
        REFERENCES library.library_branch(branch_id)
        ON DELETE CASCADE
);
CREATE TABLE IF NOT EXISTS library.book_loans(
    book_id serial NOT NULL,
    branch_id serial NOT NULL,
    card_no serial NOT NULL,
    date_out date,
    due_date date,
    PRIMARY KEY (book_id, branch_id, card_no),
    FOREIGN KEY (book_id)
        REFERENCES library.book(book_id)
        ON DELETE CASCADE,
    FOREIGN KEY (branch_id)
        REFERENCES library.library_branch(branch_id)
        ON DELETE CASCADE,
    FOREIGN KEY (card_no)
        REFERENCES library.borrower(card_no)
        ON DELETE CASCADE
);
CREATE TABLE IF NOT EXISTS library.library_branch(
    branch_id serial PRIMARY KEY,
    branch_name varchar(225),
    branch_address varchar(225)
);
CREATE TABLE IF NOT EXISTS library.borrower(
    card_no SERIAL PRIMARY KEY,
    name VARCHAR(225),
    address VARCHAR(225),
    phone VARCHAR(14)
);