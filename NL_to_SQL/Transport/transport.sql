
/*
--------------------------------
-- Database: transport_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS Bus (
    bus_id INTEGER PRIMARY KEY,
    bus_plate TEXT NOT NULL,
    bus_company TEXT NOT NULL,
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


-- SQL INSERT Statements for transport_db
-- Total: 20 Inserts

-- Populate Bus (5)
INSERT INTO Bus (bus_id, bus_plate, bus_company, capacity) VALUES (1, 'Dhaka Metro B 11-1234', 'Hanif', 40);
INSERT INTO Bus (bus_id, bus_plate, bus_company, capacity) VALUES (2, 'Dhaka Metro B 11-5678', 'Ena', 36);
INSERT INTO Bus (bus_id, bus_plate, bus_company, capacity) VALUES (3, 'Raj Metro B 11-9900', 'Shyamoli', 40);
INSERT INTO Bus (bus_id, bus_plate, bus_company, capacity) VALUES (4, 'Dhaka Metro B 12-1111', 'Desh Travels', 40);
INSERT INTO Bus (bus_id, bus_plate, bus_company, capacity) VALUES (5, 'Raj Metro B 11-2222', 'Akota', 44);

-- Populate Route (5)
INSERT INTO Route (route_id, origin, destination, distance_km) VALUES (101, 'Dhaka', 'Rajshahi', 260);
INSERT INTO Route (route_id, origin, destination, distance_km) VALUES (102, 'Dhaka', 'Sylhet', 245);
INSERT INTO Route (route_id, origin, destination, distance_km) VALUES (103, 'Rajshahi', 'Chattogram', 450);
INSERT INTO Route (route_id, origin, destination, distance_km) VALUES (104, 'Dhaka', 'Khulna', 270);
INSERT INTO Route (route_id, origin, destination, distance_km) VALUES (105, 'Sylhet', 'Dhaka', 245);

-- Populate Ticket (10)
INSERT INTO Ticket (ticket_id, bus_id, route_id, passenger_name, seat_num, issue_date, fare) 
VALUES (5001, 1, 101, 'Karim Ahmed', 'A1', '2025-10-24', 700);
INSERT INTO Ticket (ticket_id, bus_id, route_id, passenger_name, seat_num, issue_date, fare) 
VALUES (5002, 2, 102, 'Rahima Begum', 'B2', '2025-10-24', 600);
INSERT INTO Ticket (ticket_id, bus_id, route_id, passenger_name, seat_num, issue_date, fare) 
VALUES (5003, 1, 101, 'Salman Khan', 'A2', '2025-10-25', 700);
INSERT INTO Ticket (ticket_id, bus_id, route_id, passenger_name, seat_num, issue_date, fare) 
VALUES (5004, 3, 103, 'Arif Hossain', 'C1', '2025-10-25', 1200);
INSERT INTO Ticket (ticket_id, bus_id, route_id, passenger_name, seat_num, issue_date, fare) 
VALUES (5005, 4, 104, 'Fatima Akter', 'D1', '2025-10-25', 650);
INSERT INTO Ticket (ticket_id, bus_id, route_id, passenger_name, seat_num, issue_date, fare) 
VALUES (5006, 2, 102, 'Joynul Abedin', 'B3', '2025-10-26', 600);
INSERT INTO Ticket (ticket_id, bus_id, route_id, passenger_name, seat_num, issue_date, fare) 
VALUES (5007, 1, 101, 'Nasrin Sultana', 'A3', '2025-10-26', 700);
INSERT INTO Ticket (ticket_id, bus_id, route_id, passenger_name, seat_num, issue_date, fare) 
VALUES (5008, 3, 101, 'Mofizul Islam', 'A4', '2025-1Two-Step, 700);
INSERT INTO Ticket (ticket_id, bus_id, route_id, passenger_name, seat_num, issue_date, fare) 
VALUES (5009, 2, 105, 'Priya Saha', 'C2', '2025-10-27', 600);
INSERT INTO Ticket (ticket_id, bus_id, route_id, passenger_name, seat_num, issue_date, fare) 
VALUES (5010, 5, 101, 'Ratan Kumar', 'B1', '2025-10-27', 680);
