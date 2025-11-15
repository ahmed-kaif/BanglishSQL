/*
--------------------------------
-- Database: government_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS Citizens (
    nid_no TEXT PRIMARY KEY,
    c_name TEXT NOT NULL,
    c_district TEXT,
    dob DATE
);

CREATE TABLE IF NOT EXISTS Services (
    service_id INTEGER PRIMARY KEY,
    service_name TEXT NOT NULL, -- e.g., Passport, NID Correction
    fees INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS Applications (
    app_id INTEGER PRIMARY KEY,
    nid_no TEXT,
    service_id INTEGER,
    status TEXT, -- e.g., Pending, Approved
    apply_date DATE,
    FOREIGN KEY (nid_no) REFERENCES Citizens(nid_no),
    FOREIGN KEY (service_id) REFERENCES Services(service_id)
);

-- SQL INSERT Statements for government_db
-- Total: 20 Inserts

-- Populate Citizens (8)
INSERT INTO Citizens (nid_no, c_name, c_district, dob) VALUES ('1980123456789', 'Karim Uddin', 'Dhaka', '1980-05-15');
INSERT INTO Citizens (nid_no, c_name, c_district, dob) VALUES ('1992987654321', 'Rina Akter', 'Dhaka', '1992-11-20');
INSERT INTO Citizens (nid_no, c_name, c_district, dob) VALUES ('1985111111111', 'Rahman', 'Bogura', '1985-01-30');
INSERT INTO Citizens (nid_no, c_name, c_district, dob) VALUES ('1995222222222', 'Salma', 'Bogura', '1995-07-22');
INSERT INTO Citizens (nid_no, c_name, c_district, dob) VALUES ('1975333333333', 'Jamila', 'Rajshahi', '1975-03-10');
INSERT INTO Citizens (nid_no, c_name, c_district, dob) VALUES ('1990111111111', 'Jamal', 'Khulna', '1990-01-01');
INSERT INTO Citizens (nid_no, c_name, c_district, dob) VALUES ('1988444444444', 'Inactive Citizen', 'Sylhet', '1988-02-02'); -- For nested query
INSERT INTO Citizens (nid_no, c_name, c_district, dob) VALUES ('1970555555555', 'Test Citizen', 'Test District', '1970-01-01'); -- For DELETE

-- Populate Services (5)
INSERT INTO Services (service_id, service_name, fees) VALUES (1, 'Passport', 4025);
INSERT INTO Services (service_id, service_name, fees) VALUES (2, 'NID Correction', 345);
INSERT INTO Services (service_id, service_name, fees) VALUES (3, 'Birth Certificate', 50);
INSERT INTO Services (service_id, service_name, fees) VALUES (4, 'Unused Service', 1000); -- For nested query
INSERT INTO Services (service_id, service_name, fees) VALUES (5, 'Test Service', 10); -- For DELETE

-- Populate Applications (7)
INSERT INTO Applications (app_id, nid_no, service_id, status, apply_date) VALUES (1001, '1980123456789', 1, 'Pending', '2025-10-01');
INSERT INTO Applications (app_id, nid_no, service_id, status, apply_date) VALUES (1002, '1992987654321', 1, 'Pending', '2025-10-05');
INSERT INTO Applications (app_id, nid_no, service_id, status, apply_date) VALUES (1003, '1985111111111', 2, 'Approved', '2025-09-15');
INSERT INTO Applications (app_id, nid_no, service_id, status, apply_date) VALUES (1004, '1995222222222', 3, 'Approved', '2025-10-10');
INSERT INTO Applications (app_id, nid_no, service_id, status, apply_date) VALUES (1005, '1970555555555', 1, 'Pending', '2025-10-11'); -- For DELETE
INSERT INTO Applications (app_id, nid_no, service_id, status, apply_date) VALUES (1006, '1980123456789', 2, 'Pending', '2025-10-20');
INSERT INTO Applications (app_id, nid_no, service_id, status, apply_date) VALUES (1007, '1992987654321', 3, 'Approved', '2025-09-01');
