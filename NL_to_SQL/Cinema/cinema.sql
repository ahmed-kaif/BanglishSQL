
/*
--------------------------------
-- Database: cinema_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS Movies (
    movie_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    genre TEXT,
    release_date DATE
);

CREATE TABLE IF NOT EXISTS Theatres (
    theatre_id INTEGER PRIMARY KEY,
    t_name TEXT NOT NULL,
    location TEXT
);

CREATE TABLE IF NOT EXISTS Showtimes (
    show_id INTEGER PRIMARY KEY,
    movie_id INTEGER,
    theatre_id INTEGER,
    show_time DATETIME,
    ticket_price INTEGER,
    available_seats INTEGER,
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    FOREIGN KEY (theatre_id) REFERENCES Theatres(theatre_id)
);

CREATE TABLE IF NOT EXISTS Bookings (
    book_id INTEGER PRIMARY KEY,
    show_id INTEGER,
    cust_name TEXT,
    seats_booked INTEGER,
    FOREIGN KEY (show_id) REFERENCES Showtimes(show_id)
);

-- SQL INSERT Statements for cinema_db
-- Total: 20 Inserts

-- Populate Movies (6)
INSERT INTO Movies (movie_id, title, genre, release_date) VALUES (1, 'Oppenheimer', 'Drama', '2023-07-21');
INSERT INTO Movies (movie_id, title, genre, release_date) VALUES (2, 'Barbie', 'Comedy', '2023-07-21');
INSERT INTO Movies (movie_id, title, genre, release_date) VALUES (3, 'Jawan', 'Action', '2023-09-07');
INSERT INTO Movies (movie_id, title, genre, release_date) VALUES (4, 'Priyotoma', 'Romance', '2023-06-29');
INSERT INTO Movies (movie_id, title, genre, release_date) VALUES (5, 'Unassigned Movie', 'Mystery', '2024-01-01'); -- For nested query
INSERT INTO Movies (movie_id, title, genre, release_date) VALUES (6, 'Test Movie', 'Test', '2024-01-01'); -- For DELETE

-- Populate Theatres (5)
INSERT INTO Theatres (theatre_id, t_name, location) VALUES (1, 'Star Cineplex, Bashundhara City', 'Panthapath');
INSERT INTO Theatres (theatre_id, t_name, location) VALUES (2, 'Blockbuster Cinemas, Jamuna', 'Jamuna Future Park');
INSERT INTO Theatres (theatre_id, t_name, location) VALUES (3, 'Modhumita', 'Motijheel');
INSERT INTO Theatres (theatre_id, t_name, location) VALUES (4, 'Lion Cinemas', 'Keraniganj');
INSERT INTO Theatres (theatre_id, t_name, location) VALUES (5, 'Empty Hall', 'Uttara'); -- For nested query

-- Populate Showtimes (5)
INSERT INTO Showtimes (show_id, movie_id, theatre_id, show_time, ticket_price, available_seats) VALUES (101, 1, 1, '2025-10-25 18:00:00', 500, 100);
INSERT INTO Showtimes (show_id, movie_id, theatre_id, show_time, ticket_price, available_seats) VALUES (102, 3, 1, '2025-10-25 19:00:00', 500, 100);
INSERT INTO Showtimes (show_id, movie_id, theatre_id, show_time, ticket_price, available_seats) VALUES (103, 4, 2, '2025-10-25 20:00:00', 450, 100);
INSERT INTO Showtimes (show_id, movie_id, theatre_id, show_time, ticket_price, available_seats) VALUES (104, 3, 3, '2025-10-25 17:00:00', 300, 100);
INSERT INTO Showtimes (show_id, movie_id, theatre_id, show_time, ticket_price, available_seats) VALUES (105, 6, 1, '2025-10-25 10:00:00', 100, 100); -- For DELETE

-- Populate Bookings (4)
INSERT INTO Bookings (book_id, show_id, cust_name, cust_phone, seats_booked) VALUES (501, 101, 'Rahim', '01711111123', 3);
INSERT INTO Bookings (book_id, show_id, cust_name, cust_phone, seats_booked) VALUES (502, 103, 'Karim', '01811111124', 2);
INSERT INTO Bookings (book_id, show_id, cust_name, cust_phone, seats_booked) VALUES (503, 103, 'Laila', '01911111125', 4);
INSERT INTO Bookings (book_id, show_id, cust_name, cust_phone, seats_booked) VALUES (504, 104, 'Mina', '01511111126', 2);
