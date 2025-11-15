/*
================================================================
 SQL Schema Script for real_estate_db
================================================================
*/

-- Create Agents table
CREATE TABLE IF NOT EXISTS Agents (
    agent_id INTEGER PRIMARY KEY,
    a_name TEXT NOT NULL,
    a_phone TEXT
);

-- Create Properties table
CREATE TABLE IF NOT EXISTS Properties (
    prop_id INTEGER PRIMARY KEY,
    p_address TEXT,
    p_area TEXT, -- e.g., Gulshan, Mirpur
    price REAL,
    status TEXT, -- e.g., For Sale, Sold
    agent_id INTEGER,
    FOREIGN KEY (agent_id) REFERENCES Agents(agent_id)
);

-- Create Clients table
CREATE TABLE IF NOT EXISTS Clients (
    client_id INTEGER PRIMARY KEY,
    client_name TEXT NOT NULL,
    budget REAL,
    agent_id INTEGER,
    FOREIGN KEY (agent_id) REFERENCES Agents(agent_id)
);


-- SQL INSERT Statements for real_estate_db
-- Total: 10 Inserts

-- Populate Agents (3)
INSERT INTO Agents (agent_id, a_name, a_phone) VALUES (501, 'Rofiq Ahmed', '01711223344');
INSERT INTO Agents (agent_id, a_name, a_phone) VALUES (502, 'Salma Khan', '01811556677');
INSERT INTO Agents (agent_id, a_name, a_phone) VALUES (503, 'Babul Hossain', '01911121212');

-- Populate Properties (5)
INSERT INTO Properties (prop_id, p_address, p_area, price, status, agent_id) 
VALUES (101, 'Flat A1, House 5, Rd 10, Gulshan 1', 'Gulshan', 25000000, 'For Sale', 501);
INSERT INTO Properties (prop_id, p_address, p_area, price, status, agent_id) 
VALUES (102, 'Plot 20, Block C, Mirpur 10', 'Mirpur', 12000000, 'For Sale', 502);
INSERT INTO Properties (prop_id, p_address, p_area, price, status, agent_id) 
VALUES (103, 'Apartment 5B, Rd 27, Dhanmondi', 'Dhanmondi', 30000000, 'Sold', 501);
INSERT INTO Properties (prop_id, p_address, p_area, price, status, agent_id) 
VALUES (104, 'House 15, Sector 4, Uttara', 'Uttara', 18000000, 'For Sale', 502);
INSERT INTO Properties (prop_id, p_address, p_area, price, status, agent_id) 
VALUES (105, 'Flat C4, Mirpur DOHS', 'Mirpur', 9500000, 'For Sale', 503);

-- Populate Clients (2)
INSERT INTO Clients (client_id, client_name, budget, agent_id) 
VALUES (201, 'Nasim Talukder', 10000000, 502);
INSERT INTO Clients (client_id, client_name, budget, agent_id) 
VALUES (202, 'Farhana Islam', 22000000, 501);


INSERT INTO Agents (agent_id, a_name, a_phone) VALUES (1, 'Rofiq', '01711111001');
INSERT INTO Agents (agent_id, a_name, a_phone) VALUES (2, 'Salam', '01811111002');
INSERT INTO Agents (agent_id, a_name, a_phone) VALUES (3, 'Kamal', '01711111123');
INSERT INTO Agents (agent_id, a_name, a_phone) VALUES (4, 'Jamila', '01911111004'); -- Agent with no properties
