/*
================================================================
 SQL Schema Script for hotel_db
================================================================
*/

CREATE TABLE IF NOT EXISTS Hotels (
    hotel_id INTEGER PRIMARY KEY AUTOINCREMENT,
    hotel_name TEXT NOT NULL,
    location TEXT NOT NULL,
    rating REAL -- Optional: e.g., 1 to 5 stars
);

CREATE TABLE IF NOT EXISTS Rooms (
    room_id INTEGER PRIMARY KEY AUTOINCREMENT,
    hotel_id INTEGER NOT NULL,
    room_number TEXT NOT NULL, -- Room number like '101', 'A203'
    room_type TEXT NOT NULL CHECK(room_type IN ('Single', 'Double', 'Suite', 'Family')),
    price_per_night REAL NOT NULL CHECK(price_per_night > 0),
    is_available BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id) ON DELETE CASCADE -- If hotel is deleted, its rooms are deleted
);

CREATE TABLE IF NOT EXISTS Guests (
    guest_id INTEGER PRIMARY KEY AUTOINCREMENT,
    guest_name TEXT NOT NULL,
    guest_phone TEXT UNIQUE NOT NULL, -- Assuming phone is unique identifier
    guest_email TEXT UNIQUE, -- Optional, but good to have
    address TEXT -- Optional
);

CREATE TABLE IF NOT EXISTS Bookings (
    booking_id INTEGER PRIMARY KEY AUTOINCREMENT,
    guest_id INTEGER NOT NULL,
    room_id INTEGER NOT NULL,
    check_in_date DATE NOT NULL,
    check_out_date DATE NOT NULL,
    total_price REAL, -- Can be calculated or stored
    booking_status TEXT DEFAULT 'Confirmed' CHECK(booking_status IN ('Confirmed', 'Cancelled', 'Checked-in', 'Checked-out')),
    FOREIGN KEY (guest_id) REFERENCES Guests(guest_id) ON DELETE SET NULL, -- Keep booking record if guest deleted? Or CASCADE? Depends on req.
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id) ON DELETE SET NULL, -- Keep booking if room deleted? Or CASCADE?
    CHECK(check_out_date > check_in_date) -- Ensure checkout is after checkin
);

-- Optional: Indexes for faster lookups
CREATE INDEX IF NOT EXISTS idx_room_hotel ON Rooms(hotel_id);
CREATE INDEX IF NOT EXISTS idx_room_type ON Rooms(room_type);
CREATE INDEX IF NOT EXISTS idx_booking_guest ON Bookings(guest_id);
CREATE INDEX IF NOT EXISTS idx_booking_room ON Bookings(room_id);
CREATE INDEX IF NOT EXISTS idx_booking_dates ON Bookings(check_in_date, check_out_date);
CREATE INDEX IF NOT EXISTS idx_guest_phone ON Guests(guest_phone);
CREATE INDEX IF NOT EXISTS idx_hotel_location ON Hotels(location);

-- Sample Data for hotel_db

-- Insert Hotels
INSERT INTO Hotels (hotel_name, location, rating) VALUES ('Hotel Raj Palace', 'Rajshahi', 4.5);
INSERT INTO Hotels (hotel_name, location, rating) VALUES ('Green Heaven Resort', 'Rajshahi', 4.0);
INSERT INTO Hotels (hotel_name, location, rating) VALUES ('Cox Today', 'Cox''s Bazar', 4.8);
INSERT INTO Hotels (hotel_name, location, rating) VALUES ('Dhaka Regency', 'Dhaka', 4.6);

-- Insert Rooms for Hotel Raj Palace (hotel_id = 1)
INSERT INTO Rooms (hotel_id, room_number, room_type, price_per_night, is_available) VALUES (1, '101', 'Single', 1500, TRUE);
INSERT INTO Rooms (hotel_id, room_number, room_type, price_per_night, is_available) VALUES (1, '102', 'Double', 2500, TRUE);
INSERT INTO Rooms (hotel_id, room_number, room_type, price_per_night, is_available) VALUES (1, '201', 'Suite', 4500, FALSE); -- Let's make one unavailable

-- Insert Rooms for Green Heaven Resort (hotel_id = 2)
INSERT INTO Rooms (hotel_id, room_number, room_type, price_per_night, is_available) VALUES (2, 'A1', 'Double', 2200, TRUE);

-- Insert Guests
INSERT INTO Guests (guest_name, guest_phone, guest_email) VALUES ('Ali Hasan', '01711111111', 'ali.hasan@email.com');
INSERT INTO Guests (guest_name, guest_phone, guest_email) VALUES ('Fatima Chowdhury', '01922222222', 'fatima.c@email.com');
INSERT INTO Guests (guest_name, guest_phone) VALUES ('Rahim Sheikh', '01533333333');

-- Insert Bookings
-- Ali Hasan books Room 102 (Double) at Hotel Raj Palace (room_id depends on insertion order, assuming 2)
INSERT INTO Bookings (guest_id, room_id, check_in_date, check_out_date, booking_status) VALUES (1, 2, '2025-11-01', '2025-11-03', 'Confirmed');
-- Fatima Chowdhury books Room A1 (Double) at Green Heaven (room_id depends on insertion order, assuming 4)
INSERT INTO Bookings (guest_id, room_id, check_in_date, check_out_date, booking_status) VALUES (2, 4, '2025-11-05', '2025-11-08', 'Checked-in');
-- Rahim Sheikh books Room 101 (Single) at Hotel Raj Palace (room_id depends on insertion order, assuming 1)
INSERT INTO Bookings (guest_id, room_id, check_in_date, check_out_date, booking_status) VALUES (3, 1, '2025-11-10', '2025-11-12', 'Confirmed');
-- Ali Hasan books another room later (let's assume room_id 1 is available again)
INSERT INTO Bookings (guest_id, room_id, check_in_date, check_out_date, booking_status) VALUES (1, 1, '2025-12-01', '2025-12-05', 'Confirmed');
