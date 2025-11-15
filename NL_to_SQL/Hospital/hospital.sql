/*
--------------------------------
-- Database: hospital_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS Doctors (
    doc_id INTEGER PRIMARY KEY,
    doc_name TEXT NOT NULL,
    specialization TEXT
);

CREATE TABLE IF NOT EXISTS Patients (
    patient_id INTEGER PRIMARY KEY,
    p_name TEXT NOT NULL,
    p_age INTEGER,
    p_address TEXT,
    p_phone TEXT
);

CREATE TABLE IF NOT EXISTS Appointments (
    app_id INTEGER PRIMARY KEY,
    patient_id INTEGER,
    doc_id INTEGER,
    app_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doc_id) REFERENCES Doctors(doc_id)
);

-- SQL INSERT Statements for hospital_db
-- Total: 20 Inserts

-- Populate Doctors (6)
INSERT INTO Doctors (doc_id, doc_name, specialization) VALUES (1, 'Dr. Alam', 'Cardiology');
INSERT INTO Doctors (doc_id, doc_name, specialization) VALUES (2, 'Dr. Farhana', 'Medicine');
INSERT INTO Doctors (doc_id, doc_name, specialization) VALUES (3, 'Dr. Bashir', 'Neurology');
INSERT INTO Doctors (doc_id, doc_name, specialization) VALUES (4, 'Dr. Salma Ajmeri', 'Gynaecology');
INSERT INTO Doctors (doc_id, doc_name, specialization) VALUES (5, 'Dr. Karim', 'Medicine');
INSERT INTO Doctors (doc_id, doc_name, specialization) VALUES (6, 'Dr. Bipasha', 'Pediatrics');

-- Populate Patients (8)
INSERT INTO Patients (patient_id, p_name, p_age, p_phone) VALUES (101, 'Salma', 52, '01711223344');
INSERT INTO Patients (patient_id, p_name, p_age, p_phone) VALUES (102, 'Rofiq Mia', 65, '01811556677');
INSERT INTO Patients (patient_id, p_name, p_age, p_phone) VALUES (103, 'Afsana', 28, '01911121212');
INSERT INTO Patients (patient_id, p_name, p_age, p_phone) VALUES (104, 'Jamil', 35, '01511334455');
INSERT INTO Patients (patient_id, p_name, p_age, p_phone) VALUES (105, 'Test Patient', 40, '01611778899');
INSERT INTO Patients (patient_id, p_name, p_age, p_phone) VALUES (106, 'Halima', 58, '01311445566');
INSERT INTO Patients (patient_id, p_name, p_age, p_phone) VALUES (107, 'Kashem', 19, '01722334455');
INSERT INTO Patients (patient_id, p_name, p_age, p_phone) VALUES (108, 'Nadia', 31, '01833445566');

-- Populate Appointments (6)
INSERT INTO Appointments (app_id, patient_id, doc_id, app_date, fee) VALUES (2001, 101, 1, '2025-11-10', 1200);
INSERT INTO Appointments (app_id, patient_id, doc_id, app_date, fee) VALUES (2002, 102, 2, '2025-11-10', 800);
INSERT INTO Appointments (app_id, patient_id, doc_id, app_date, fee) VALUES (2003, 103, 4, '2025-11-11', 1000);
INSERT INTO Appointments (app_id, patient_id, doc_id, app_date, fee) VALUES (2004, 104, 2, '2025-11-11', 800);
INSERT INTO Appointments (app_id, patient_id, doc_id, app_date, fee) VALUES (2005, 106, 1, '2025-11-12', 1200);
INSERT INTO Appointments (app_id, patient_id, doc_id, app_date, fee) VALUES (2006, 101, 1, '2025-11-17', 1000);
