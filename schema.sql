-- ====================================================================
-- schema.sql
-- Creates the SQLite tables for Books, Authors, BookAuthors, and Quotes.
-- Terminal command (run first): sqlite3 library.db ".read schema.sql"
-- ====================================================================

-- Allow SQLite to enforce foreign keys
PRAGMA foreign_keys = ON;

-- Child -> Parent order to be able to re-run script
DROP TABLE IF EXISTS Quotes;
DROP TABLE IF EXISTS BookAuthors;
DROP TABLE IF EXISTS Books;
DROP TABLE IF EXISTS Authors;

-- Authors: Name, nationality, birth_year
CREATE TABLE Authors (
    id  INTEGER PRIMARY KEY AUTOINCREMENT, 
    name TEXT NOT NULL, 
    nationality TEXT, 
    birth_year INTEGER
);

-- Books: Title, published_year, genre, read_status
CREATE TABLE Books (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL, 
    published_year INTEGER,
    genre TEXT,
    read_status TEXT 
);

-- Link author and book, create joint ID
CREATE TABLE BookAuthors (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    book_id INTEGER NOT NULL,
    author_id INTEGER NOT NULL,
    UNIQUE (book_id, author_id),
    FOREIGN KEY (book_id) REFERENCES Books(id) ON DELETE CASCADE, 
    FOREIGN KEY (author_id) REFERENCES Authors(id) ON DELETE CASCADE
);

-- Quotes: quote_text, book_author_id
CREATE TABLE Quotes  (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    quote_text TEXT NOT NULL,
    book_author_id INTEGER NOT NULL,
    FOREIGN KEY (book_author_id) REFERENCES BookAuthors(id) ON DELETE CASCADE
); 

-- Indexes improve lookups by author and by the linked author-book record.
-- The UNIQUE(book_id, author_id) constraint already creates an index for book-author pairs and prevents duplicate relationships.

-- Speeds up queries that find book-author relationships for a specific author.
CREATE INDEX idx_bookauthors_author_id
ON BookAuthors(author_id);

-- Speeds up queries that retrieve quotes linked to a specific book-author record.
CREATE INDEX idx_quotes_book_author_id
ON Quotes(book_author_id);