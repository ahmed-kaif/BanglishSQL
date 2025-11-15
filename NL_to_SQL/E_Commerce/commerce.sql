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


-- SQL INSERT Statements for ecommerce_db
-- Total: 20 Inserts

-- Populate Customers (7)
INSERT INTO Customers (cust_id, c_name, c_city, c_phone) VALUES (1, 'Rahim', 'Dhaka', '01711111001');
INSERT INTO Customers (cust_id, c_name, c_city, c_phone) VALUES (2, 'Karim', 'Dhaka', '01811111002');
INSERT INTO Customers (cust_id, c_name, c_city, c_phone) VALUES (3, 'Asha', 'Rajshahi', '01911111003');
INSERT INTO Customers (cust_id, c_name, c_city, c_phone) VALUES (4, 'Mizan', 'Chattogram', '01511111004');
INSERT INTO Customers (cust_id, c_name, c_city, c_phone) VALUES (5, 'Rina', 'Rajshahi', '01611111005'); -- For nested query
INSERT INTO Customers (cust_id, c_name, c_city, c_phone) VALUES (6, 'Babul Ahmed', 'Dhaka', '01711111999');
INSERT INTO Customers (cust_id, c_name, c_city, c_phone) VALUES (8, 'Test Customer', 'Test', 'TEST-008'); -- For DELETE

-- Populate Products (7)
INSERT INTO Products (prod_id, p_name, price, category) VALUES (1, 'Laptop', 80000, 'Electronics');
INSERT INTO Products (prod_id, p_name, price, category) VALUES (2, 'Smartphone', 25000, 'Electronics');
INSERT INTO Products (prod_id, p_name, price, category) VALUES (3, 'Shampoo', 450, 'Toiletries');
INSERT INTO Products (prod_id, p_name, price, category) VALUES (4, 'Rice', 3000, 'Groceries');
INSERT INTO Products (prod_id, p_name, price, category) VALUES (5, 'T-Shirt', 500, 'Apparel');
INSERT INTO Products (prod_id, p_name, price, category) VALUES (6, 'Unsold Item', 100, 'Misc'); -- For nested query
INSERT INTO Products (prod_id, p_name, price, category) VALUES (9, 'Test Product', 1, 'Test'); -- For DELETE

-- Populate Orders (3)
INSERT INTO Orders (order_id, cust_id, order_date) VALUES (1001, 1, '2025-10-20');
INSERT INTO Orders (order_id, cust_id, order_date) VALUES (1002, 2, '2025-10-21');
INSERT INTO Orders (order_id, cust_id, order_date) VALUES (1004, 8, '2025-10-22'); -- For DELETE

-- Populate OrderDetails (3)
INSERT INTO OrderDetails (detail_id, order_id, prod_id, quantity) VALUES (5001, 1001, 1, 1);
INSERT INTO OrderDetails (detail_id, order_id, prod_id, quantity) VALUES (5002, 1001, 3, 2);
INSERT INTO OrderDetails (detail_id, order_id, prod_id, quantity) VALUES (5003, 1002, 2, 1);
