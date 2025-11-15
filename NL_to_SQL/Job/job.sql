/*
--------------------------------
-- Database: job_portal_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS Companies (
    comp_id INTEGER PRIMARY KEY,
    comp_name TEXT NOT NULL,
    hq_location TEXT
);

CREATE TABLE IF NOT EXISTS Jobs (
    job_id INTEGER PRIMARY KEY,
    comp_id INTEGER,
    job_title TEXT NOT NULL,
    salary_taka INTEGER,
    job_desc TEXT,
    status TEXT, -- e.g., Open, Closed
    FOREIGN KEY (comp_id) REFERENCES Companies(comp_id)
);

CREATE TABLE IF NOT EXISTS Applicants (
    app_id INTEGER PRIMARY KEY,
    job_id INTEGER,
    app_name TEXT NOT NULL,
    app_email TEXT,
    cv_path TEXT,
    FOREIGN KEY (job_id) REFERENCES Jobs(job_id)
);


-- SQL INSERT Statements for job_portal_db
-- Total: 20 Inserts

-- Populate Companies (6)
INSERT INTO Companies (comp_id, comp_name, hq_location) VALUES (1, 'Grameenphone', 'Dhaka');
INSERT INTO Companies (comp_id, comp_name, hq_location) VALUES (2, 'Pathao', 'Dhaka');
INSERT INTO Companies (comp_id, comp_name, hq_location) VALUES (3, 'Robi', 'Dhaka');
INSERT INTO Companies (comp_id, comp_name, hq_location) VALUES (4, 'Tiger IT', 'Dhaka');
INSERT INTO Companies (comp_id, comp_name, hq_location) VALUES (5, 'Inactive Company', 'Khulna'); -- For nested query
INSERT INTO Companies (comp_id, comp_name, hq_location) VALUES (6, 'Test Company', 'Rajshahi'); -- For DELETE

-- Populate Jobs (8)
INSERT INTO Jobs (job_id, comp_id, job_title, salary_taka, status) VALUES (101, 1, 'Software Engineer', 80000, 'Open');
INSERT INTO Jobs (job_id, comp_id, job_title, salary_taka, status) VALUES (102, 1, 'Network Engineer', 75000, 'Open');
INSERT INTO Jobs (job_id, comp_id, job_title, salary_taka, status) VALUES (103, 2, 'Software Engineer', 90000, 'Open');
INSERT INTO Jobs (job_id, comp_id, job_title, salary_taka, status) VALUES (104, 2, 'Operations Manager', 60000, 'Closed');
INSERT INTO Jobs (job_id, comp_id, job_title, salary_taka, status) VALUES (105, 3, 'Data Analyst', 65000, 'Open');
INSERT INTO Jobs (job_id, comp_id, job_title, salary_taka, status) VALUES (106, 4, 'QA Engineer', 55000, 'Open');
INSERT INTO Jobs (job_id, comp_id, job_title, salary_taka, status) VALUES (107, 1, 'Unfilled Job', 50000, 'Open'); -- For nested query
INSERT INTO Jobs (job_id, comp_id, job_title, salary_taka, status) VALUES (108, 6, 'Test Job', 1000, 'Open'); -- For DELETE

-- Populate Applicants (6)
INSERT INTO Applicants (app_id, job_id, app_name, app_email) VALUES (501, 101, 'Rahim', 'rahim@gmail.com');
INSERT INTO Applicants (app_id, job_id, app_name, app_email) VALUES (502, 101, 'Karima', 'karima@gmail.com');
INSERT INTO Applicants (app_id, job_id, app_name, app_email) VALUES (503, 103, 'Rahim', 'rahim@gmail.com');
INSERT INTO Applicants (app_id, job_id, app_name, app_email) VALUES (504, 103, 'Salman', 'salman@yahoo.com');
INSERT INTO Applicants (app_id, job_id, app_name, app_email) VALUES (505, 105, 'Fatima', 'fatima@live.com');
INSERT INTO Applicants (app_id, job_id, app_name, app_email) VALUES (506, 101, 'Laila', 'laila@gmail.com');
