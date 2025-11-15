/*
--------------------------------
-- Database: telecom_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS Plans (
    plan_id INTEGER PRIMARY KEY,
    plan_name TEXT NOT NULL,
    monthly_fee REAL,
    data_gb INTEGER
);

CREATE TABLE IF NOT EXISTS Users (
    user_id INTEGER PRIMARY KEY,
    user_name TEXT,
    phone_number TEXT NOT NULL,
    plan_id INTEGER,
    FOREIGN KEY (plan_id) REFERENCES Plans(plan_id)
);

CREATE TABLE IF NOT EXISTS CallRecords (
    call_id INTEGER PRIMARY KEY,
    user_id INTEGER,
    call_duration_min INTEGER,
    call_date DATE,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);


-- SQL INSERT Statements for telecom_db
-- Total: 20 Inserts

-- Populate Plans (5)
INSERT INTO Plans (plan_id, plan_name, monthly_fee, data_gb) VALUES (1, 'Postpaid 5GB', 499, 5);
INSERT INTO Plans (plan_id, plan_name, monthly_fee, data_gb) VALUES (2, 'Prepaid', 0, 0);
INSERT INTO Plans (plan_id, plan_name, monthly_fee, data_gb) VALUES (3, 'Prepaid 10GB', 299, 10);
INSERT INTO Plans (plan_id, plan_name, monthly_fee, data_gb) VALUES (4, 'Corporate', 1000, 50);
INSERT INTO Plans (plan_id, plan_name, monthly_fee, data_gb) VALUES (5, 'Unused Plan', 99, 1); -- For nested query

-- Populate Users (8)
INSERT INTO Users (user_id, user_name, phone_number, plan_id) VALUES (1, 'Rahim', '01711223344', 1);
INSERT INTO Users (user_id, user_name, phone_number, plan_id) VALUES (2, 'Karim', '01811556677', 2);
INSERT INTO Users (user_id, user_name, phone_number, plan_id) VALUES (3, 'Fatima', '01911121212', 3);
INSERT INTO Users (user_id, user_name, phone_number, plan_id) VALUES (4, 'Jamil', '01511334455', 1);
INSERT INTO Users (user_id, user_name, phone_number, plan_id) VALUES (5, 'Afsana', '01611778899', 2);
INSERT INTO Users (user_id, user_name, phone_number, plan_id) VALUES (6, 'Babul', '01511223344', 2);
INSERT INTO Users (user_id, user_name, phone_number, plan_id) VALUES (7, 'Laila', '01711998877', 3);
INSERT INTO Users (user_id, user_name, phone_number, plan_id) VALUES (8, 'Nadia', '01833445566', 1); -- This user won't have calls

-- Populate CallRecords (7)
INSERT INTO CallRecords (call_id, user_id, call_duration_min, call_date) VALUES (1001, 1, 20, '2025-10-20');
INSERT INTO CallRecords (call_id, user_id, call_duration_min, call_date) VALUES (1002, 2, 65, '2025-10-21');
INSERT INTO CallRecords (call_id, user_id, call_duration_min, call_date) VALUES (1003, 1, 10, '2025-10-21');
INSERT INTO CallRecords (call_id, user_id, call_duration_min, call_date) VALUES (1004, 3, 120, '2025-10-22');
INSERT INTO CallRecords (call_id, user_id, call_duration_min, call_date) VALUES (1005, 4, 30, '2025-10-22');
INSERT INTO CallRecords (call_id, user_id, call_duration_min, call_date) VALUES (1006, 2, 5, '2025-10-23');
INSERT INTO CallRecords (call_id, user_id, call_duration_min, call_date) VALUES (1007, 1, 70, '2025-10-24');
