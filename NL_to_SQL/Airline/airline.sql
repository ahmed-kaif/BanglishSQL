/*
================================================================
 SQL Schema Script for airline_db
================================================================
*/

CREATE TABLE IF NOT EXISTS Airlines (
    airline_id INTEGER PRIMARY KEY AUTOINCREMENT,
    airline_name TEXT NOT NULL UNIQUE,
    country TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS Airports (
    airport_id INTEGER PRIMARY KEY AUTOINCREMENT,
    airport_name TEXT NOT NULL UNIQUE,
    city TEXT NOT NULL,
    country TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS Flights (
    flight_id INTEGER PRIMARY KEY AUTOINCREMENT,
    flight_number TEXT NOT NULL UNIQUE,
    airline_id INTEGER NOT NULL,
    origin_airport_id INTEGER NOT NULL,
    destination_airport_id INTEGER NOT NULL,
    FOREIGN KEY (airline_id) REFERENCES Airlines(airline_id) ON DELETE CASCADE,
    FOREIGN KEY (origin_airport_id) REFERENCES Airports(airport_id) ON DELETE RESTRICT,
    FOREIGN KEY (destination_airport_id) REFERENCES Airports(airport_id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS Schedules (
    schedule_id INTEGER PRIMARY KEY AUTOINCREMENT,
    flight_id INTEGER NOT NULL,
    departure_time DATETIME NOT NULL,
    arrival_time DATETIME NOT NULL,
    aircraft_type TEXT,
    status TEXT NOT NULL DEFAULT 'On-Time' CHECK(status IN ('On-Time', 'Delayed', 'Cancelled')),
    FOREIGN KEY (flight_id) REFERENCES Flights(flight_id) ON DELETE CASCADE,
    CHECK(arrival_time > departure_time)
);

CREATE TABLE IF NOT EXISTS Passengers (
    passenger_id INTEGER PRIMARY KEY AUTOINCREMENT,
    p_name TEXT NOT NULL,
    passport_no TEXT UNIQUE,
    phone TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS Bookings (
    booking_id INTEGER PRIMARY KEY AUTOINCREMENT,
    passenger_id INTEGER NOT NULL,
    schedule_id INTEGER NOT NULL,
    seat_no TEXT NOT NULL,
    fare REAL NOT NULL CHECK(fare > 0),
    booking_status TEXT NOT NULL DEFAULT 'Confirmed' CHECK(booking_status IN ('Confirmed', 'Cancelled')),
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id) ON DELETE CASCADE,
    FOREIGN KEY (schedule_id) REFERENCES Schedules(schedule_id) ON DELETE CASCADE,
    UNIQUE(schedule_id, seat_no)
);

-- Optional: Indexes for faster lookups
CREATE INDEX IF NOT EXISTS idx_airport_city ON Airports(city);
CREATE INDEX IF NOT EXISTS idx_flight_airline ON Flights(airline_id);
CREATE INDEX IF NOT EXISTS idx_flight_origin ON Flights(origin_airport_id);
CREATE INDEX IF NOT EXISTS idx_flight_destination ON Flights(destination_airport_id);
CREATE INDEX IF NOT EXISTS idx_schedule_flight ON Schedules(flight_id);
CREATE INDEX IF NOT EXISTS idx_booking_passenger ON Bookings(passenger_id);
CREATE INDEX IF NOT EXISTS idx_booking_schedule ON Bookings(schedule_id);


-- Sample Data for airline_db

-- Insert Airlines (3)
INSERT INTO Airlines (airline_name, country) 
VALUES ('Biman Bangladesh', 'Bangladesh');
INSERT INTO Airlines (airline_name, country) 
VALUES ('US-Bangla Airlines', 'Bangladesh');
INSERT INTO Airlines (airline_name, country) 
VALUES ('Novoair', 'Bangladesh');

-- Insert Airports (3)
INSERT INTO Airports (airport_name, city, country) 
VALUES ('Shahjalal International Airport', 'Dhaka', 'Bangladesh');
INSERT INTO Airports (airport_name, city, country) 
VALUES ('Shah Amanat International Airport', 'Chattogram', 'Bangladesh');
INSERT INTO Airports (airport_name, city, country) 
VALUES ('Coxs Bazar Airport', 'Coxs Bazar', 'Bangladesh');

-- Insert Passengers (3)
INSERT INTO Passengers (p_name, passport_no, phone) 
VALUES ('Rezaul Karim', 'BC123456', '01711111111');
INSERT INTO Passengers (p_name, passport_no, phone) 
VALUES ('Salma Hayek', 'A987654', '01922222222');
INSERT INTO Passengers (p_name, passport_no, phone) 
VALUES ('Arif Hossain', 'BD765432', '01833333333');

-- Insert Flights (2)
-- Flight 1: Biman, Dhaka (1) to Chattogram (2)
INSERT INTO Flights (flight_number, airline_id, origin_airport_id, destination_airport_id) 
VALUES ('BG433', 1, 1, 2);
-- Flight 2: US-Bangla (2), Dhaka (1) to Coxs Bazar (3)
INSERT INTO Flights (flight_number, airline_id, origin_airport_id, destination_airport_id) 
VALUES ('BS141', 2, 1, 3);

-- Insert Schedules (2)
-- Schedule 1: Biman Flight 1
INSERT INTO Schedules (flight_id, departure_time, arrival_time, aircraft_type, status) 
VALUES (1, '2025-12-01 09:00:00', '2025-12-01 10:00:00', 'Boeing 737', 'On-Time');
-- Schedule 2: US-Bangla Flight 2
INSERT INTO Schedules (flight_id, departure_time, arrival_time, aircraft_type, status) 
VALUES (2, '2025-12-01 10:30:00', '2025-12-01 11:30:00', 'ATR 72', 'On-Time');

-- Insert Bookings (2)
-- Booking 1: Rezaul (1) on Biman Schedule (1)
INSERT INTO Bookings (passenger_id, schedule_id, seat_no, fare, booking_status) 
VALUES (1, 1, 'A1', 3500, 'Confirmed');
-- Booking 2: Arif (3) on US-Bangla Schedule (2)
INSERT INTO Bookings (passenger_id, schedule_id, seat_no, fare, booking_status) 
VALUES (3, 2, 'B4', 4500, 'Confirmed');
