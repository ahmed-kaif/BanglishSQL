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

CREATE TABLE IF NOT EXISTS Orders (
    order_id INTEGER PRIMARY KEY,
    cust_id INTEGER,
    item_id INTEGER,
    quantity INTEGER,
    FOREIGN KEY (cust_id) REFERENCES Customers(cust_id),
    FOREIGN KEY (item_id) REFERENCES MenuItems(item_id)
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


-- SQL INSERT Statements for restaurant_db
-- Total: 20 Inserts

-- Populate MenuItems (10)
INSERT INTO MenuItems (item_id, item_name, price, category) VALUES (1, 'Kacchi Biryani', 280, 'Main Course');
INSERT INTO MenuItems (item_id, item_name, price, category) VALUES (2, 'Chicken Grill (Quarter)', 150, 'Main Course');
INSERT INTO MenuItems (item_id, item_name, price, category) VALUES (3, 'Naan Ruti', 30, 'Bread');
INSERT INTO MenuItems (item_id, item_name, price, category) VALUES (4, 'Borhani', 40, 'Drinks');
INSERT INTO MenuItems (item_id, item_name, price, category) VALUES (5, 'Firni', 60, 'Dessert');
INSERT INTO MenuItems (item_id, item_name, price, category) VALUES (6, 'Chicken Roast', 160, 'Main Course');
INSERT INTO MenuItems (item_id, item_name, price, category) VALUES (7, 'Beef Rezala', 220, 'Main Course');
INSERT INTO MenuItems (item_id, item_name, price, category) VALUES (8, 'Falooda', 180, 'Dessert');
INSERT INTO MenuItems (item_id, item_name, price, category) VALUES (9, 'Soft Drink', 30, 'Drinks');
INSERT INTO MenuItems (item_id, item_name, price, category) VALUES (10, 'Test Food', 10, 'Test'); -- For DELETE query

-- Populate Customers (5)
INSERT INTO Customers (cust_id, c_name, c_phone) VALUES (101, 'Rofiq Ahmed', '01711223344');
INSERT INTO Customers (cust_id, c_name, c_phone) VALUES (102, 'Salma', '01811556677');
INSERT INTO Customers (cust_id, c_name, c_phone) VALUES (103, 'Karim', '01911121212');
INSERT INTO Customers (cust_id, c_name, c_phone) VALUES (104, 'Jamil', '01511334455');
INSERT INTO Customers (cust_id, c_name, c_phone) VALUES (105, 'Afsana', '01611778899'); -- This customer won't have orders

-- Populate Orders (5)
INSERT INTO Orders (order_id, cust_id, item_id, quantity) VALUES (501, 101, 1, 2);
INSERT INTO Orders (order_id, cust_id, item_id, quantity) VALUES (502, 101, 4, 2);
INSERT INTO Orders (order_id, cust_id, item_id, quantity) VALUES (503, 102, 2, 4);
INSERT INTO Orders (order_id, cust_id, item_id, quantity) VALUES (504, 102, 3, 4);
INSERT INTO Orders (order_id, cust_id, item_id, quantity) VALUES (505, 103, 1, 1);
