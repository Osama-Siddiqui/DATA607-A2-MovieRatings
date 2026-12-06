-- DATA 607 - Assignment 2
-- SQL and R: Movie Ratings
-- Author: Osama Siddiqui
-- Database: data607
-- Database Management System: PostgreSQL

-- 1. Create schema / if not exists is for users trying to recreate this project rename as needed

CREATE SCHEMA IF NOT EXISTS assignment2;


-- 2. Create tables / I debated added a comments column but didn't think i'd be able to manage how this woudl affect the data

CREATE TABLE assignment2.users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL
);

CREATE TABLE assignment2.movies (
    movie_id INT PRIMARY KEY,
    movie_title VARCHAR(200) NOT NULL,
    release_year INT
);

CREATE TABLE assignment2.ratings (
    user_id INT REFERENCES assignment2.users(user_id),
    movie_id INT REFERENCES assignment2.movies(movie_id),
    rating INT CHECK (rating BETWEEN 1 AND 5),
    PRIMARY KEY (user_id, movie_id)
);


-- 3. Populate users table / populate names as you see fit or keep it as is.

INSERT INTO assignment2.users
    (user_id, user_name)
VALUES
    (1, 'Participant 1'),
    (2, 'Participant 2'),
    (3, 'Participant 3'),
    (4, 'Participant 4'),
    (5, 'Participant 5');


-- 4. Populate movies table / I decided to with movies that i generated a lot of interest in my friend group.

INSERT INTO assignment2.movies
    (movie_id, movie_title, release_year)
VALUES
    (1, 'Oppenheimer', 2023),
    (2, 'Demon Slayer: Kimetsu no Yaiba - The Movie: Infinity Castle', 2025),
    (3, 'Sinners', 2025),
    (4, 'Superman', 2025),
    (5, 'SpiderMan: Brand New Day', 2026),
    (6, 'The Odyssey', 2026);


-- 5. Populate ratings table / game them a template and told them to rate the movies which cut down some work for me.
-- NULL represents movies that participants have not seen.

INSERT INTO assignment2.ratings
    (user_id, movie_id, rating)
VALUES
    -- Participant 1
    (1, 1, 4),
    (1, 2, 3),
    (1, 3, 4),
    (1, 4, 4),
    (1, 5, NULL),
    (1, 6, NULL),

    -- Participant 2
    (2, 1, 4),
    (2, 2, 4),
    (2, 3, 5),
    (2, 4, 4),
    (2, 5, 4),
    (2, 6, 5),

    -- Participant 3
    (3, 1, 4),
    (3, 2, 4),
    (3, 3, 5),
    (3, 4, 4),
    (3, 5, 4),
    (3, 6, NULL),

    -- Participant 4
    (4, 1, 5),
    (4, 2, 4),
    (4, 3, 5),
    (4, 4, 4),
    (4, 5, 4),
    (4, 6, 5),

    -- Participant 5
    (5, 1, 5),
    (5, 2, 4),
    (5, 3, 4),
    (5, 4, 4),
    (5, 5, 3),
    (5, 6, 5);


-- 6. Verify data

SELECT * FROM assignment2.users;
SELECT * FROM assignment2.movies;
SELECT * FROM assignment2.ratings;


-- 7. Check for missing ratings

SELECT
    COUNT(*) AS total_records,
    COUNT(rating) AS completed_ratings,
    COUNT(*) - COUNT(rating) AS missing_ratings
FROM assignment2.ratings;


-- 8. Join tables and retrieve data for R analysis - run this command and either click on the download icon or press f8 to export this data as a csv file 
SELECT
    u.user_id,
    u.user_name,
    m.movie_id,
    m.movie_title,
    m.release_year,
    r.rating
FROM assignment2.ratings r
INNER JOIN assignment2.users u
    ON r.user_id = u.user_id
INNER JOIN assignment2.movies m
    ON r.movie_id = m.movie_id
ORDER BY u.user_id, m.movie_id;
