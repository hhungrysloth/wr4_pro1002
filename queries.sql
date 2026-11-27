-- ====================================================================
-- queries.sql
-- Contains the required SELECT queries for books, authors, and quotes.
-- Terminal command (run after data.sql): sqlite3 library.db ".read queries.sql"
-- ====================================================================

-- All books and the number of quotes linked to each book
-- LEFT JOIN keeps books that have no quotes (count = 0)
SELECT
    b.title,
    COUNT(q.id) AS quote_count
FROM Books AS b
LEFT JOIN BookAuthors AS ba ON ba.book_id = b.id
LEFT JOIN Quotes AS q ON q.book_author_id = ba.id
GROUP BY b.id, b.title
ORDER BY quote_count DESC, b.title;

-- All authors and the number of quotes linked to each author
-- LEFT JOIN keeps authors that have no quotes (count = 0)
SELECT
    a.name,
    COUNT(q.id) AS quote_count
FROM Authors AS a
LEFT JOIN BookAuthors AS ba ON ba.author_id = a.id
LEFT JOIN Quotes AS q ON q.book_author_id = ba.id
GROUP BY a.id, a.name
ORDER BY quote_count DESC, a.name;

-- All quotes from a specific book, show quote text and author's name
SELECT
    q.quote_text,
    b.title AS book_title,
    a.name AS author_name
FROM Quotes AS q
JOIN BookAuthors AS ba ON ba.id = q.book_author_id
JOIN Books AS b ON b.id = ba.book_id
JOIN Authors AS a ON a.id = ba.author_id
WHERE b.title = 'The Secret History'
ORDER BY q.id;

-- All quotes from a specific author, show quote text and book title
SELECT
    q.quote_text,
    a.name AS author_name,
    b.title AS book_title
FROM Quotes AS q
JOIN BookAuthors AS ba ON ba.id = q.book_author_id
JOIN Authors AS a ON a.id = ba.author_id
JOIN Books AS b ON b.id = ba.book_id
WHERE a.name = 'Donna Tartt'
ORDER BY b.title, q.id;
