
/*
--------------------------------
-- Database: university_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS Departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS Teachers (
    teacher_id INTEGER PRIMARY KEY,
    t_name TEXT NOT NULL,
    t_salary REAL,
    dept_id INTEGER,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

CREATE TABLE IF NOT EXISTS Students (
    student_id INTEGER PRIMARY KEY,
    st_name TEXT NOT NULL,
    gpa REAL,
    dept_id INTEGER,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

CREATE TABLE IF NOT EXISTS Courses (
    course_id TEXT PRIMARY KEY,
    c_name TEXT NOT NULL,
    credits INTEGER
);

CREATE TABLE IF NOT EXISTS Enrollment (
    enroll_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    course_id TEXT,
    semester TEXT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);


-- SQL INSERT Statements for university_db
-- Total: 20 Inserts

-- Populate Departments (4)
INSERT INTO Departments (dept_id, dept_name) VALUES (1, 'CSE');
INSERT INTO Departments (dept_id, dept_name) VALUES (2, 'EEE');
INSERT INTO Departments (dept_id, dept_name) VALUES (3, 'ME');
INSERT INTO Departments (dept_id, dept_name) VALUES (5, 'Bangla'); -- For DML test

-- Populate Teachers (5)
INSERT INTO Teachers (teacher_id, t_name, t_salary, dept_id) VALUES (1, 'Dr. Hamid', 90000, 1);
INSERT INTO Teachers (teacher_id, t_name, t_salary, dept_id) VALUES (2, 'Dr. Salma', 92000, 2);
INSERT INTO Teachers (teacher_id, t_name, t_salary, dept_id) VALUES (3, 'Dr. Kamal', 85000, 1);
INSERT INTO Teachers (teacher_id, t_name, t_salary, dept_id) VALUES (4, 'Dr. Amin', 75000, 1);
INSERT INTO Teachers (teacher_id, t_name, t_salary, dept_id) VALUES (6, 'Test Teacher', 10000, 5); -- For DELETE

-- Populate Students (6)
INSERT INTO Students (student_id, st_name, gpa, dept_id) VALUES (1, 'Rahim', 3.75, 1);
INSERT INTO Students (student_id, st_name, gpa, dept_id) VALUES (2, 'Karim', 3.85, 1);
INSERT INTO Students (student_id, st_name, gpa, dept_id) VALUES (3, 'Fatima', 3.90, 2);
INSERT INTO Students (student_id, st_name, gpa, dept_id) VALUES (4, 'Laila', 3.8, 2);
INSERT INTO Students (student_id, st_name, gpa, dept_id) VALUES (5, 'Ratan', 3.60, 3); -- For DML test
INSERT INTO Students (student_id, st_name, gpa, dept_id) VALUES (7, 'Test Student', 2.0, 5); -- For DELETE

-- Populate Courses (3)
INSERT INTO Courses (course_id, c_name, credits) VALUES ('CSE101', 'Intro to Programming', 3);
INSERT INTO Courses (course_id, c_name, credits) VALUES ('EEE101', 'Basic Electrical Eng.', 3);
INSERT INTO Courses (course_id, c_name, credits) VALUES ('PHY101', 'Physics 101', 3);

-- Populate Enrollment (2)
INSERT INTO Enrollment (enroll_id, student_id, course_id, semester) VALUES (101, 1, 'CSE101', 'Fall 2025'); -- For DELETE
INSERT INTO Enrollment (enroll_id, student_id, course_id, semester) VALUES (102, 2, 'CSE101', 'Fall 2025');
