/*
================================================================
 SQL Schema Script for NL2SQL Code-Mixed Dataset
================================================================
*/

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

/*
--------------------------------
-- Database: ecommerce_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS Customers (
    cust_id INTEGER PRIMARY KEY,
    c_name TEXT NOT NULL,
    c_city TEXT,
    c_phone TEXT
);

CREATE TABLE IF NOT EXISTS Products (
    prod_id INTEGER PRIMARY KEY,
    p_name TEXT NOT NULL,
    price REAL,
    category TEXT
);

CREATE TABLE IF NOT EXISTS Orders (
    order_id INTEGER PRIMARY KEY,
    cust_id INTEGER,
    order_date DATE,
    FOREIGN KEY (cust_id) REFERENCES Customers(cust_id)
);

CREATE TABLE IF NOT EXISTS OrderDetails (
    detail_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    prod_id INTEGER,
    quantity INTEGER,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (prod_id) REFERENCES Products(prod_id)
);

/*
--------------------------------
-- Database: transport_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS Bus (
    bus_id INTEGER PRIMARY KEY,
    bus_plate TEXT NOT NULL,
    capacity INTEGER
);

CREATE TABLE IF NOT EXISTS Route (
    route_id INTEGER PRIMARY KEY,
    origin TEXT NOT NULL,
    destination TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS Ticket (
    ticket_id INTEGER PRIMARY KEY,
    bus_id INTEGER,
    route_id INTEGER,
    passenger_name TEXT,
    seat_num TEXT,
    issue_date DATE,
    FOREIGN KEY (bus_id) REFERENCES Bus(bus_id),
    FOREIGN KEY (route_id) REFERENCES Route(route_id)
);

/*
--------------------------------
-- Database: restaurant_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS MenuItems (
    item_id INTEGER PRIMARY KEY,
    item_name TEXT NOT NULL,
    price REAL,
    category TEXT
);

-- Re-using Customers table schema from ecommerce_db for simplicity if in same script
-- If separate DBs, this Customers table is local to restaurant_db
CREATE TABLE IF NOT EXISTS Customers (
    cust_id INTEGER PRIMARY KEY,
    c_name TEXT NOT NULL,
    c_city TEXT,
    c_phone TEXT
);

CREATE TABLE IF NOT EXISTS RestaurantCustomers (
    cust_id INTEGER PRIMARY KEY,
    c_name TEXT,
    c_phone TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS RestaurantOrders (
    order_id INTEGER PRIMARY KEY,
    cust_id INTEGER,
    item_id INTEGER,
    quantity INTEGER,
    order_time DATETIME,
    FOREIGN KEY (cust_id) REFERENCES RestaurantCustomers(cust_id),
    FOREIGN KEY (item_id) REFERENCES MenuItems(item_id)
);

/*
--------------------------------
-- Database: telecom_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS Plans (
    plan_id INTEGER PRIMARY KEY,
    plan_name TEXT NOT NULL,
    monthly_fee REAL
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

/*
--------------------------------
-- Database: bank_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS BankCustomers (
    cust_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    address TEXT,
    nid_no TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS Accounts (
    acc_no TEXT PRIMARY KEY,
    cust_id INTEGER,
    acc_type TEXT,
    balance REAL,
    FOREIGN KEY (cust_id) REFERENCES BankCustomers(cust_id)
);

CREATE TABLE IF NOT EXISTS Transactions (
    trans_id INTEGER PRIMARY KEY,
    acc_no TEXT,
    amount REAL,
    trans_date DATETIME,
    trans_type TEXT, -- e.g., Deposit, Withdrawal
    FOREIGN KEY (acc_no) REFERENCES Accounts(acc_no)
);

/*
--------------------------------
-- Database: library_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS Books (
    book_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    author TEXT,
    isbn TEXT,
    status TEXT -- e.g., Available, Loaned
);

CREATE TABLE IF NOT EXISTS Members (
    member_id INTEGER PRIMARY KEY,
    m_name TEXT NOT NULL,
    m_email TEXT,
    join_date DATE
);

CREATE TABLE IF NOT EXISTS Loans (
    loan_id INTEGER PRIMARY KEY,
    book_id INTEGER,
    member_id INTEGER,
    loan_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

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

/*
--------------------------------
-- Database: cinema_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS Movies (
    movie_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    genre TEXT,
    release_date DATE
);

CREATE TABLE IF NOT EXISTS Theatres (
    theatre_id INTEGER PRIMARY KEY,
    t_name TEXT NOT NULL,
    location TEXT
);

CREATE TABLE IF NOT EXISTS Showtimes (
    show_id INTEGER PRIMARY KEY,
    movie_id INTEGER,
    theatre_id INTEGER,
    show_time DATETIME,
    available_seats INTEGER,
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    FOREIGN KEY (theatre_id) REFERENCES Theatres(theatre_id)
);

CREATE TABLE IF NOT EXISTS Bookings (
    book_id INTEGER PRIMARY KEY,
    show_id INTEGER,
    cust_name TEXT,
    seats_booked INTEGER,
    FOREIGN KEY (show_id) REFERENCES Showtimes(show_id)
);

/*
--------------------------------
-- Database: social_media_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS SocialUsers (
    user_id INTEGER PRIMARY KEY,
    username TEXT NOT NULL,
    join_date DATE
);

CREATE TABLE IF NOT EXISTS Posts (
    post_id INTEGER PRIMARY KEY,
    user_id INTEGER,
    post_text TEXT,
    post_time DATETIME,
    likes INTEGER,
    FOREIGN KEY (user_id) REFERENCES SocialUsers(user_id)
);

CREATE TABLE IF NOT EXISTS Comments (
    comment_id INTEGER PRIMARY KEY,
    post_id INTEGER,
    user_id INTEGER,
    comment_text TEXT,
    comment_time DATETIME,
    FOREIGN KEY (post_id) REFERENCES Posts(post_id),
    FOREIGN KEY (user_id) REFERENCES SocialUsers(user_id)
);

/*
--------------------------------
-- Database: inventory_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS InventoryProducts (
    prod_id INTEGER PRIMARY KEY,
    p_name TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS Warehouses (
    w_id INTEGER PRIMARY KEY,
    w_location TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS Stock (
    stock_id INTEGER PRIMARY KEY,
    prod_id INTEGER,
    w_id INTEGER,
    quantity_on_hand INTEGER,
    FOREIGN KEY (prod_id) REFERENCES InventoryProducts(prod_id),
    FOREIGN KEY (w_id) REFERENCES Warehouses(w_id)
);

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
    service_name TEXT NOT NULL -- e.g., Passport, NID Correction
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

/*
--------------------------------
-- Database: real_estate_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS Agents (
    agent_id INTEGER PRIMARY KEY,
    a_name TEXT NOT NULL,
    a_phone TEXT
);

CREATE TABLE IF NOT EXISTS Properties (
    prop_id INTEGER PRIMARY KEY,
    p_address TEXT,
    p_area TEXT, -- e.g., Gulshan, Mirpur
    price REAL,
    agent_id INTEGER,
    status TEXT, -- e.g., For Sale, Sold
    FOREIGN KEY (agent_id) REFERENCES Agents(agent_id)
);

CREATE TABLE IF NOT EXISTS Clients (
    client_id INTEGER PRIMARY KEY,
    client_name TEXT NOT NULL,
    budget REAL
);