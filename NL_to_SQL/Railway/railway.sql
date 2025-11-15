/*
================================================================
 SQL Schema Script for railway_db
================================================================
*/

CREATE TABLE IF NOT EXISTS Stations (
    station_id INTEGER PRIMARY KEY AUTOINCREMENT,
    station_name TEXT NOT NULL UNIQUE,
    city TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS Trains (
    train_id INTEGER PRIMARY KEY AUTOINCREMENT,
    train_name TEXT NOT NULL UNIQUE,
    capacity INTEGER NOT NULL CHECK(capacity > 0),
    train_type TEXT NOT NULL CHECK(train_type IN ('Intercity', 'Local', 'Mail'))
);

CREATE TABLE IF NOT EXISTS Routes (
    route_id INTEGER PRIMARY KEY AUTOINCREMENT,
    origin_station_id INTEGER NOT NULL,
    destination_station_id INTEGER NOT NULL,
    distance_km REAL NOT NULL CHECK(distance_km > 0),
    FOREIGN KEY (origin_station_id) REFERENCES Stations(station_id),
    FOREIGN KEY (destination_station_id) REFERENCES Stations(station_id),
    UNIQUE(origin_station_id, destination_station_id)
);

CREATE TABLE IF NOT EXISTS Schedules (
    schedule_id INTEGER PRIMARY KEY AUTOINCREMENT,
    train_id INTEGER NOT NULL,
    route_id INTEGER NOT NULL,
    departure_time DATETIME NOT NULL,
    arrival_time DATETIME NOT NULL,
    FOREIGN KEY (train_id) REFERENCES Trains(train_id),
    FOREIGN KEY (route_id) REFERENCES Routes(route_id),
    CHECK(arrival_time > departure_time)
);

CREATE TABLE IF NOT EXISTS Passengers (
    passenger_id INTEGER PRIMARY KEY AUTOINCREMENT,
    p_name TEXT NOT NULL,
    p_phone TEXT NOT NULL UNIQUE,
    p_email TEXT UNIQUE
);

CREATE TABLE IF NOT EXISTS Tickets (
    ticket_id INTEGER PRIMARY KEY AUTOINCREMENT,
    schedule_id INTEGER NOT NULL,
    passenger_id INTEGER NOT NULL,
    seat_no TEXT NOT NULL,
    fare REAL NOT NULL CHECK(fare > 0),
    booking_status TEXT NOT NULL DEFAULT 'Confirmed' CHECK(booking_status IN ('Confirmed', 'Cancelled')),
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (schedule_id) REFERENCES Schedules(schedule_id),
    FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id),
    UNIQUE(schedule_id, seat_no)
);

-- Optional: Indexes for faster lookups
CREATE INDEX IF NOT EXISTS idx_station_city ON Stations(city);
CREATE INDEX IF NOT EXISTS idx_train_type ON Trains(train_type);
CREATE INDEX IF NOT EXISTS idx_schedule_train ON Schedules(train_id);
CREATE INDEX IF NOT EXISTS idx_schedule_route ON Schedules(route_id);
CREATE INDEX IF NOT EXISTS idx_ticket_schedule ON Tickets(schedule_id);
CREATE INDEX IF NOT EXISTS idx_ticket_passenger ON Tickets(passenger_id);


-- Sample Data for railway_db

-- Insert Stations (4)
INSERT INTO Stations (station_name, city) VALUES ('Kamlapur', 'Dhaka');
INSERT INTO Stations (station_name, city) VALUES ('Rajshahi', 'Rajshahi');
INSERT INTO Stations (station_name, city) VALUES ('Chattogram', 'Chattogram');
INSERT INTO Stations (station_name, city) VALUES ('Airport', 'Dhaka');

-- Insert Trains (3)
INSERT INTO Trains (train_name, capacity, train_type) 
VALUES ('Silk City Express', 850, 'Intercity');
INSERT INTO Trains (train_name, capacity, train_type) 
VALUES ('Padma Express', 900, 'Intercity');
INSERT INTO Trains (train_name, capacity, train_type) 
VALUES ('Suborno Express', 800, 'Intercity');

-- Insert Routes (2)
-- Route 1: Dhaka (Kamlapur) to Rajshahi
INSERT INTO Routes (origin_station_id, destination_station_id, distance_km) 
VALUES (1, 2, 343);
-- Route 2: Dhaka (Kamlapur) to Chattogram
INSERT INTO Routes (origin_station_id, destination_station_id, distance_km) 
VALUES (1, 3, 321);

-- Insert Schedules (2)
-- Schedule 1: Silk City (Train 1) on Dhaka-Rajshahi (Route 1)
INSERT INTO Schedules (train_id, route_id, departure_time, arrival_time) 
VALUES (1, 1, '2025-11-10 14:40:00', '2025-11-10 20:20:00');
-- Schedule 2: Suborno (Train 3) on Dhaka-Chattogram (Route 2)
INSERT INTO Schedules (train_id, route_id, departure_time, arrival_time) 
VALUES (3, 2, '2025-11-11 07:00:00', '2025-11-11 12:30:00');

-- Insert Passengers (2)
INSERT INTO Passengers (p_name, p_phone) 
VALUES ('Rina Akter', '01911111111');
INSERT INTO Passengers (p_name, p_phone) 
VALUES ('Masud Rana', '01822222222');

-- Insert Tickets (2)
-- Ticket 1: Rina (Passenger 1) on Silk City (Schedule 1)
INSERT INTO Tickets (schedule_id, passenger_id, seat_no, fare, booking_status) 
VALUES (1, 1, 'GA-12', 480, 'Confirmed');
-- Ticket 2: Masud (Passenger 2) on Suborno (Schedule 2)
INSERT INTO Tickets (schedule_id, passenger_id, seat_no, fare, booking_status) 
VALUES (2, 2, 'CHA-05', 550, 'Confirmed');
