/*
================================================================
 SQL Schema Script for blood_donation_db
================================================================
*/

CREATE TABLE IF NOT EXISTS Donors (
    donor_id INTEGER PRIMARY KEY AUTOINCREMENT,
    donor_name TEXT NOT NULL,
    blood_group TEXT NOT NULL CHECK(blood_group IN ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-')),
    phone TEXT NOT NULL UNIQUE,
    city TEXT NOT NULL,
    last_donation_date DATE
);

CREATE TABLE IF NOT EXISTS Recipients (
    recipient_id INTEGER PRIMARY KEY AUTOINCREMENT,
    recipient_name TEXT NOT NULL,
    blood_group TEXT NOT NULL CHECK(blood_group IN ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-')),
    hospital TEXT NOT NULL,
    city TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS BloodBanks (
    bank_id INTEGER PRIMARY KEY AUTOINCREMENT,
    bank_name TEXT NOT NULL UNIQUE,
    location TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS Donations (
    donation_id INTEGER PRIMARY KEY AUTOINCREMENT,
    donor_id INTEGER NOT NULL,
    bank_id INTEGER NOT NULL,
    donation_date DATE NOT NULL DEFAULT CURRENT_DATE,
    blood_group TEXT NOT NULL, -- Storing group at time of donation
    FOREIGN KEY (donor_id) REFERENCES Donors(donor_id) ON DELETE CASCADE,
    FOREIGN KEY (bank_id) REFERENCES BloodBanks(bank_id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS Requests (
    request_id INTEGER PRIMARY KEY AUTOINCREMENT,
    recipient_id INTEGER NOT NULL,
    required_group TEXT NOT NULL CHECK(required_group IN ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-')),
    request_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status TEXT NOT NULL DEFAULT 'Pending' CHECK(status IN ('Pending', 'Fulfilled', 'Cancelled')),
    FOREIGN KEY (recipient_id) REFERENCES Recipients(recipient_id) ON DELETE CASCADE
);

-- Optional: Indexes for faster lookups
CREATE INDEX IF NOT EXISTS idx_donor_blood_group ON Donors(blood_group);
CREATE INDEX IF NOT EXISTS idx_donor_city ON Donors(city);
CREATE INDEX IF NOT EXISTS idx_recipient_blood_group ON Recipients(blood_group);
CREATE INDEX IF NOT EXISTS idx_recipient_hospital ON Recipients(hospital);
CREATE INDEX IF NOT EXISTS idx_donation_donor ON Donations(donor_id);
CREATE INDEX IF NOT EXISTS idx_donation_bank ON Donations(bank_id);
CREATE INDEX IF NOT EXISTS idx_request_recipient ON Requests(recipient_id);
CREATE INDEX IF NOT EXISTS idx_request_group_status ON Requests(required_group, status);


-- Sample Data for blood_donation_db

-- Insert Donors (5)
INSERT INTO Donors (donor_name, blood_group, phone, city, last_donation_date) 
VALUES ('Anisul Haque', 'A+', '01711111111', 'Dhaka', '2024-05-10');
INSERT INTO Donors (donor_name, blood_group, phone, city, last_donation_date) 
VALUES ('Babul Ahmed', 'B+', '01722222222', 'Rajshahi', '2024-07-15');
INSERT INTO Donors (donor_name, blood_group, phone, city, last_donation_date) 
VALUES ('Fatima Begum', 'O+', '01733333333', 'Dhaka', '2024-01-20');
INSERT INTO Donors (donor_name, blood_group, phone, city) 
VALUES ('David Gomes', 'O-', '01744444444', 'Khulna'); -- Never donated
INSERT INTO Donors (donor_name, blood_group, phone, city, last_donation_date) 
VALUES ('Emon Chowdhury', 'AB+', '01755555555', 'Rajshahi', '2024-08-01');

-- Insert Recipients (3)
INSERT INTO Recipients (recipient_name, blood_group, hospital, city) 
VALUES ('Laila Banu', 'AB+', 'RMCH', 'Rajshahi');
INSERT INTO Recipients (recipient_name, blood_group, hospital, city) 
VALUES ('Kamal Hossain', 'A+', 'DMCH', 'Dhaka');
INSERT INTO Recipients (recipient_name, blood_group, hospital, city) 
VALUES ('Rokeya Sultana', 'B+', 'Square Hospital', 'Dhaka');

-- Insert BloodBanks (2)
INSERT INTO BloodBanks (bank_name, location) 
VALUES ('Badhon (DU)', 'Dhaka University');
INSERT INTO BloodBanks (bank_name, location) 
VALUES ('Rajshahi Blood Bank', 'RMCH, Rajshahi');

-- Insert Donations (3)
-- Anisul Haque (donor_id=1) donating at Badhon (bank_id=1)
INSERT INTO Donations (donor_id, bank_id, donation_date, blood_group) 
VALUES (1, 1, '2024-05-10', 'A+');
-- Babul Ahmed (donor_id=2) donating at Rajshahi (bank_id=2)
INSERT INTO Donations (donor_id, bank_id, donation_date, blood_group) 
VALUES (2, 2, '2024-07-15', 'B+');
-- Fatima Begum (donor_id=3) donating at Badhon (bank_id=1)
INSERT INTO Donations (donor_id, bank_id, donation_date, blood_group) 
VALUES (3, 1, '2024-01-20', 'O+');

-- Insert Requests (2)
-- Laila Banu (recipient_id=1) needs AB+
INSERT INTO Requests (recipient_id, required_group, request_date, status) 
VALUES (1, 'AB+', '2025-10-20', 'Pending');
-- Kamal Hossain (recipient_id=2) needs A+
INSERT INTO Requests (recipient_id, required_group, request_date, status) 
VALUES (2, 'A+', '2025-10-22', 'Fulfilled');
