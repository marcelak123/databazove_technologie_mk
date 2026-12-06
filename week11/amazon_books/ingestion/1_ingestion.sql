\set ON_ERROR_STOP on

BEGIN;

CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.books (
    isbn TEXT,
    title TEXT,
    author TEXT,
    year TEXT,
    publisher TEXT
);

CREATE TABLE IF NOT EXISTS bronze.users (
    userid TEXT,
    fname TEXT,
    lname TEXT,
    age TEXT,
    gender TEXT,
    occupationid TEXT,
    educationid TEXT
);

CREATE TABLE IF NOT EXISTS bronze.ratings (
    rating_id BIGINT GENERATED ALWAYS AS IDENTITY,
    isbn TEXT,
    userid TEXT,
    rating TEXT,
    datetime TEXT
);

CREATE TABLE IF NOT EXISTS bronze.occupations (
    occupationid TEXT,
    name TEXT
);

CREATE TABLE IF NOT EXISTS bronze.education_levels (
    educationid TEXT,
    name TEXT
);

TRUNCATE TABLE
    bronze.books,
    bronze.users,
    bronze.ratings,
    bronze.occupations,
    bronze.education_levels
RESTART IDENTITY;

\COPY bronze.books FROM 'data/books.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',', ENCODING 'UTF8');

\COPY bronze.users FROM 'data/users.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',', ENCODING 'UTF8');

\COPY bronze.ratings (isbn, userid, rating, datetime) FROM 'data/ratings.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',', ENCODING 'UTF8');

\COPY bronze.occupations FROM 'data/occupations.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',', ENCODING 'UTF8');

\COPY bronze.education_levels FROM 'data/education_levels.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',', ENCODING 'UTF8');

COMMIT;