/*
================================================================
 SQL Schema Script for travel_agency_db
================================================================
*/

CREATE TABLE IF NOT EXISTS Customers (
    cust_id INTEGER PRIMARY KEY AUTOINCREMENT,
    cust_name TEXT NOT NULL,
    cust_phone TEXT NOT NULL UNIQUE,
    cust_email TEXT UNIQUE,
    address TEXT
);

CREATE TABLE IF NOT EXISTS Packages (
    pkg_id INTEGER PRIMARY KEY AUTOINCREMENT,
    pkg_name TEXT NOT NULL,
    destination TEXT NOT NULL,
    duration_days INTEGER NOT NULL CHECK(duration_days > 0),
    price REAL NOT NULL CHECK(price > 0)
);

CREATE TABLE IF NOT EXISTS Agents (
    agent_id INTEGER PRIMARY KEY AUTOINCREMENT,
    agent_name TEXT NOT NULL,
    agent_phone TEXT NOT NULL UNIQUE,
    agent_email TEXT UNIQUE
);

CREATE TABLE IF NOT EXISTS Bookings (
    booking_id INTEGER PRIMARY KEY AUTOINCREMENT,
    cust_id INTEGER NOT NULL,
    pkg_id INTEGER NOT NULL,
    agent_id INTEGER, -- An agent might be optional for online bookings
    booking_date DATE NOT NULL DEFAULT CURRENT_DATE,
    travel_date DATE NOT NULL,
    num_travelers INTEGER NOT NULL DEFAULT 1 CHECK(num_travelers > 0),
    booking_status TEXT DEFAULT 'Confirmed' CHECK(booking_status IN ('Confirmed', 'Pending', 'Cancelled')),
    FOREIGN KEY (cust_id) REFERENCES Customers(cust_id) ON DELETE CASCADE,
    FOREIGN KEY (pkg_id) REFERENCES Packages(pkg_id) ON DELETE RESTRICT, -- Don't delete a package if it has bookings
    FOREIGN KEY (agent_id) REFERENCES Agents(agent_id) ON DELETE SET NULL, -- Keep booking if agent leaves
    CHECK(travel_date >= booking_date)
);

-- Optional: Indexes for faster lookups
CREATE INDEX IF NOT EXISTS idx_customer_phone ON Customers(cust_phone);
CREATE INDEX IF NOT EXISTS idx_package_destination ON Packages(destination);
CREATE INDEX IF NOT EXISTS idx_booking_cust ON Bookings(cust_id);
CREATE INDEX IF NOT EXISTS idx_booking_pkg ON Bookings(pkg_id);
CREATE INDEX IF NOT EXISTS idx_booking_agent ON Bookings(agent_id);
CREATE INDEX IF NOT EXISTS idx_booking_travel_date ON Bookings(travel_date);

-- Sample Data for travel_agency_db

-- Insert Customers (5)
INSERT INTO Customers (cust_name, cust_phone, cust_email, address) 
VALUES ('Rahman Ali', '01711111111', 'rahman.ali@gmail.com', 'Dhanmondi, Dhaka');
INSERT INTO Customers (cust_name, cust_phone, cust_email, address) 
VALUES ('Fatima Begum', '01922222222', 'fatima.b@yahoo.com', 'Motijheel, Dhaka');
INSERT INTO Customers (cust_name, cust_phone, cust_email, address) 
VALUES ('Kamal Hossain', '01833333333', 'kamal.h@gmail.com', 'Uttara, Dhaka');
INSERT INTO Customers (cust_name, cust_phone, cust_email, address) 
VALUES ('Sultana Akter', '01644444444', 'sultana.a@hotmail.com', 'Lalmatia, Dhaka');
INSERT INTO Customers (cust_name, cust_phone, cust_email, address) 
VALUES ('Farid Sheikh', '01555555555', 'farid.sheikh@gmail.com', 'Mirpur, Dhaka');

-- Insert Packages (4)
INSERT INTO Packages (pkg_name, destination, duration_days, price) 
VALUES ('Cox''s Bazar Relax Tour', 'Cox''s Bazar', 3, 8000);
INSERT INTO Packages (pkg_name, destination, duration_days, price) 
VALUES ('Sundarban Adventure', 'Sundarban', 4, 12000);
INSERT INTO Packages (pkg_name, destination, duration_days, price) 
VALUES ('Sajek Valley Escape', 'Sajek Valley', 3, 6500);
INSERT INTO Packages (pkg_name, destination, duration_days, price) 
VALUES ('Sylhet Tea Garden Tour', 'Sylhet', 2, 5000);

-- Insert Agents (2)
INSERT INTO Agents (agent_name, agent_phone, agent_email) 
VALUES ('Kashem Chowdhury', '01712345678', 'kashem.c@travels.com');
INSERT INTO Agents (agent_name, agent_phone, agent_email) 
VALUES ('Rina Khan', '01987654321', 'rina.khan@travels.com');

-- Insert Bookings (4)
-- Rahman Ali (cust_id=1) books Cox's Bazar (pkg_id=1) via Kashem (agent_id=1)
INSERT INTO Bookings (cust_id, pkg_id, agent_id, travel_date, num_travelers, booking_status) 
VALUES (1, 1, 1, '2025-12-10', 2, 'Confirmed');
-- Fatima Begum (cust_id=2) books Sundarban (pkg_id=2) via Rina Khan (agent_id=2)
INSERT INTO Bookings (cust_id, pkg_id, agent_id, travel_date, num_travelers, booking_status) 
VALUES (2, 2, 2, '2026-01-05', 4, 'Confirmed');
-- Kamal Hossain (cust_id=3) books Sajek (pkg_id=3) (online, no agent)
INSERT INTO Bookings (cust_id, pkg_id, agent_id, travel_date, num_travelers, booking_status) 
VALUES (3, 3, NULL, '2025-11-20', 1, 'Pending');
-- Rahman Ali (cust_id=1) also books Sylhet (pkg_id=4) via Kashem (agent_id=1)
INSERT INTO Bookings (cust_id, pkg_id, agent_id, travel_date, num_travelers, booking_status) 
VALUES (1, 4, 1, '2026-02-01', 2, 'Confirmed');
