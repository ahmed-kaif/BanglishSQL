/*
--------------------------------
-- Database: rideshare_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS Drivers (
    driver_id INTEGER PRIMARY KEY,
    d_name TEXT NOT NULL,
    d_rating REAL,
    vehicle_plate TEXT
);

CREATE TABLE IF NOT EXISTS Riders (
    rider_id INTEGER PRIMARY KEY,
    r_name TEXT NOT NULL,
    r_phone TEXT
);

CREATE TABLE IF NOT EXISTS Trips (
    trip_id INTEGER PRIMARY KEY,
    driver_id INTEGER,
    rider_id INTEGER,
    fare REAL,
    trip_date DATE,
    start_loc TEXT,
    end_loc TEXT,
    FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id),
    FOREIGN KEY (rider_id) REFERENCES Riders(rider_id)
);


-- SQL INSERT Statements for rideshare_db
-- Total: 20 Inserts

-- Populate Drivers (7)
INSERT INTO Drivers (driver_id, d_name, d_rating, vehicle_plate) VALUES (1, 'Arman', 4.8, 'DHA-GA-111');
INSERT INTO Drivers (driver_id, d_name, d_rating, vehicle_plate) VALUES (2, 'Babul', 4.5, 'DHA-CHA-222');
INSERT INTO Drivers (driver_id, d_name, d_rating, vehicle_plate) VALUES (3, 'Kashem', 4.9, 'DHA-GA-333');
INSERT INTO Drivers (driver_id, d_name, d_rating, vehicle_plate) VALUES (4, 'Salam', 4.2, 'DHA-GA-123');
INSERT INTO Drivers (driver_id, d_name, d_rating, vehicle_plate) VALUES (5, 'Rafiq', 4.6, 'DHA-CHA-444');
INSERT INTO Drivers (driver_id, d_name, d_rating, vehicle_plate) VALUES (6, 'Inactive Driver', 4.0, 'DHA-GA-555'); -- For nested query
INSERT INTO Drivers (driver_id, d_name, d_rating, vehicle_plate) VALUES (8, 'Test Driver', 3.0, 'TEST-008'); -- For DELETE

-- Populate Riders (8)
INSERT INTO Riders (rider_id, r_name, r_phone) VALUES (1, 'Rina', '01711111001');
INSERT INTO Riders (rider_id, r_name, r_phone) VALUES (2, 'Karim', '01811111002');
INSERT INTO Riders (rider_id, r_name, r_phone) VALUES (3, 'Sumon', '01911111003');
INSERT INTO Riders (rider_id, r_name, r_phone) VALUES (4, 'Mina', '01911111456');
INSERT INTO Riders (rider_id, r_name, r_phone) VALUES (5, 'Afif', '01611111005');
INSERT INTO Riders (rider_id, r_name, r_phone) VALUES (6, 'Nadia', '01511111006');
INSERT INTO Riders (rider_id, r_name, r_phone) VALUES (7, 'Inactive Rider', '01711111007'); -- For nested query
INSERT INTO Riders (rider_id, r_name, r_phone) VALUES (9, 'Test Rider', 'TEST-009'); -- For DELETE

-- Populate Trips (5)
INSERT INTO Trips (trip_id, driver_id, rider_id, fare, trip_date, start_loc, end_loc) VALUES (1001, 1, 2, 150, '2025-10-20', 'Mirpur', 'Gulshan');
INSERT INTO Trips (trip_id, driver_id, rider_id, fare, trip_date, start_loc, end_loc) VALUES (1002, 2, 1, 220, '2025-10-21', 'Uttara', 'Dhanmondi');
INSERT INTO Trips (trip_id, driver_id, rider_id, fare, trip_date, start_loc, end_loc) VALUES (1003, 1, 3, 180, '2025-10-22', 'Gulshan', 'Mirpur');
INSERT INTO Trips (trip_id, driver_id, rider_id, fare, trip_date, start_loc, end_loc) VALUES (1004, 3, 1, 300, '2025-10-23', 'Dhanmondi', 'Airport');
INSERT INTO Trips (trip_id, driver_id, rider_id, fare, trip_date, start_loc, end_loc) VALUES (1005, 8, 9, 50, '2025-10-24', 'Test', 'Test'); -- For DELETE
