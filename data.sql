-- ====================================================================
-- data.sql
-- Inserts 5 authors, 10 books, 10 book-author links, and 20 quotes.
-- Terminal command (run after schema.sql): sqlite3 library.db ".read data.sql"
-- ====================================================================

PRAGMA foreign_keys = ON;

-- Authors
INSERT INTO Authors (id, name, nationality, birth_year) VALUES
    (1, 'Donna Tartt', 'American', 1963),
    (2, 'George Orwell', 'British', 1903),
    (3, 'Saara El-Arifi', 'British-Sudanese-Ghanaian', 1990),
    (4, 'R. F. Kuang', 'Chinese-American', 1996),
    (5, 'Stanislaw Lem', 'Polish', 1921);

-- Books
INSERT INTO Books (id, title, published_year, genre, read_status) VALUES
    (1, 'The Secret History', 1992, 'Fantasy, Mystery, Thriller', 'Read'),
    (2, 'The Seventh Voyage', 1976, 'Science Fiction', 'Currently reading'),
    (3, '1984', 1949, 'Classics, Dystopia, Fiction', 'Currently reading'),
    (4, 'Animal Farm', 1945, 'Classics, Fiction, Dystopia', 'TBR'),
    (5, 'The Final Strife', 2022, 'Fantasy, Queer', 'TBR'),
    (6, 'Babel', 2022, 'Historical Fiction, Fantasy', 'Currently reading'),
    (7, 'The Battle Drum', 2023, 'Fantasy, Queer', 'TBR'),
    (8, 'The Ending Fire', 2024, 'Fantasy, Queer', 'TBR'),
    (9, 'Katabasis', 2025, 'Fantasy, Dark Academia', 'TBR'),
    (10, 'The Little Friend', 2002, 'Literary Fiction, Mystery', 'TBR');

-- Pair books and author to give one ID
INSERT INTO BookAuthors (id, author_id, book_id) VALUES
    (1, 1, 1),
    (2, 1, 10),
    (3, 2, 3),
    (4, 2, 4), 
    (5, 3, 5), 
    (6, 3, 7),
    (7, 3, 8), 
    (8, 4, 6), 
    (9, 4, 9),
    (10, 5, 2);

-- Quotes
INSERT INTO Quotes (quote_text, book_author_id) VALUES
    ('Forgive me, for all the things I did but mostly for the ones I did not.', 1),
    ('Cubitum eamus?', 1),
    ('It`s awful being a child, at the mercy of other people.', 2),
    ('Birds can sing and fish can swim and I can do this.', 2),
    ('BIG BROTHER IS WATCHING YOU', 3),
    ('If you want a picture of the future, imagine a boot stamping on a human face - forever.', 3),
    ('All animals are equal, but some animals are more equal than others.', 4),
    ('The creatures outside looked from pig to man, and from man to pig, and from pig to man again; but already it was impossible to say which was which.', 4),
    ('I`ve realized a world run by people who think they are better will never be better for everyone.', 5),
    ('Blood will always flow when an empire thrives.', 5),
    ('Like an eggshell, life can bloom from broken things.', 6),
    ('Freedom is not free. It has a cost. But it cannot be bought or given. Only taken. And it`s time to take ours.', 6),
    ('I also understand how easy it is to be pulled into a web of lies. How a simple recipe for purpose and belonging can also be used to brew something poisonous and deadly.', 7),
    ('Do you feel it? Cresting the horizon? The darkness drawing in, the shadows elongating . . .', 7),
    ('This is how colonialism works. It convinces us that the fallout from resistance is entirely our fault, that the immoral choice is resistance itself rather than the circumstances that demanded it.', 8),
    ('Betrayal. Translation means doing violence upon the original, means warping and distorting it for foreign, unintended eyes. So then where does that leave us? How can we conclude, except by acknowledging that an act of translation is then necessarily always an act of betrayal?', 8),
    ('This was the key to flourishing in graduate school. You could do anything if you were delusional.', 9),
    ('And if falling in love was discovery, was letting yourself be discovered the equivalent to being loved?', 9),
    ('"Nonsense!" he exclaimed. "Look, I`m the Wednesday me and youre the Tuesday me."', 10),
    ('"I look for cat." "The Cat? What for?" Terminus, just for a moment, became a mute metal statue. At last he said, lowering his voice, "I don`t know."', 10);