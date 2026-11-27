# wr4_pro1002

## Description

This project is a small SQLite database for storing books, authors, and quotes. It demonstrates relational table design, foreign keys, sample data insertion, and basic SQL queries.

## Project Files

schema.sql - Creates the database tables and relationships.
data.sql - Inserts sample authors, books, book-author links, and quotes.
queries.sql - Contains the required SELECT queries.

## Structure

The database includes:

- **Authors** — author names and additional author details (nationality and birth year)
- **Books** — book titles and additional book details (published year, genre and status on my reading list)
- **BookAuthors** — links books to their authors
- **Quotes** — quote text linked to a book and author link

## How to Run

Open a terminal in the project folder and run the scripts in this order:

sqlite3 library.db ".read schema.sql"
sqlite3 library.db ".read data.sql"
sqlite3 library.db ".read queries.sql"

This creates "library.db", loads the sample data, and runs the queries.

## Reflections

I think I need to have a little academic guiding session before the exam. Because I'm writing code and I think I'm able to get things to work a lot of the time with searching and troubleshooting, but I don't neccessarily understand why it works hahah. And maybe no coder knows how it works but I kinda want to understand why. 