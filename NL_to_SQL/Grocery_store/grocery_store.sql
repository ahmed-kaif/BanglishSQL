/*
================================================================
 SQL Schema Script for grocery_store_db
================================================================
*/

CREATE TABLE IF NOT EXISTS Suppliers (
    supplier_id INTEGER PRIMARY KEY AUTOINCREMENT,
    s_name TEXT NOT NULL UNIQUE,
    s_contact TEXT NOT NULL UNIQUE,
    s_city TEXT
);

CREATE TABLE IF NOT EXISTS Products (
    prod_id INTEGER PRIMARY KEY AUTOINCREMENT,
    p_name TEXT NOT NULL UNIQUE,
    category TEXT NOT NULL,
    price_taka REAL NOT NULL CHECK(price_taka > 0),
    stock_kg REAL NOT NULL DEFAULT 0 CHECK(stock_kg >= 0),
    supplier_id INTEGER,
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS Customers (
    cust_id INTEGER PRIMARY KEY AUTOINCREMENT,
    c_name TEXT NOT NULL,
    phone TEXT NOT NULL UNIQUE,
    address_area TEXT
);

CREATE TABLE IF NOT EXISTS Orders (
    order_id INTEGER PRIMARY KEY AUTOINCREMENT,
    cust_id INTEGER,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    total_bill_taka REAL NOT NULL CHECK(total_bill_taka >= 0),
    FOREIGN KEY (cust_id) REFERENCES Customers(cust_id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS OrderDetails (
    order_detail_id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id INTEGER NOT NULL,
    prod_id INTEGER NOT NULL,
    quantity REAL NOT NULL CHECK(quantity > 0),
    price_per_unit_taka REAL NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (prod_id) REFERENCES Products(prod_id) ON DELETE RESTRICT
);

-- Optional: Indexes for faster lookups
CREATE INDEX IF NOT EXISTS idx_product_name ON Products(p_name);
CREATE INDEX IF NOT EXISTS idx_product_category ON Products(category);
CREATE INDEX IF NOT EXISTS idx_customer_area ON Customers(address_area);
CREATE INDEX IF NOT EXISTS idx_order_customer ON Orders(cust_id);
CREATE INDEX IF NOT EXISTS idx_orderdetail_order ON OrderDetails(order_id);
CREATE INDEX IF NOT EXISTS idx_orderdetail_product ON OrderDetails(prod_id);


-- Sample Data for grocery_store_db

-- Insert Suppliers (2)
INSERT INTO Suppliers (s_name, s_contact, s_city) 
VALUES ('PRAN Group', '01611111111', 'Dhaka');
INSERT INTO Suppliers (s_name, s_contact, s_city) 
VALUES ('Fresh Ltd.', '01822222222', 'Chattogram');

-- Insert Products (5)
INSERT INTO Products (p_name, category, price_taka, stock_kg, supplier_id) 
VALUES ('Miniket Chal', 'Chal', 70, 500, 2);
INSERT INTO Products (p_name, category, price_taka, stock_kg, supplier_id) 
VALUES ('Moshur Dal', 'Dal', 130, 300, 2);
INSERT INTO Products (p_name, category, price_taka, stock_kg, supplier_id) 
VALUES ('Rupchanda Soyabean Tel', 'Tel', 180, 150, 1);
INSERT INTO Products (p_name, category, price_taka, stock_kg, supplier_id) 
VALUES ('Lux Saban', 'Saban', 45, 400, 1);
INSERT INTO Products (p_name, category, price_taka, stock_kg, supplier_id) 
VALUES ('Aarong Doodh', 'Doodh', 90, 100, 1);

-- Insert Customers (3)
INSERT INTO Customers (c_name, phone, address_area) 
VALUES ('Jamal Bhuiyan', '01711111111', 'Dhanmondi');
INSERT INTO Customers (c_name, phone, address_area) 
VALUES ('Sabina Khatun', '01922222222', 'Mirpur');
INSERT INTO Customers (c_name, phone, address_area) 
VALUES ('Rofiq Ahmed', '01833333333', 'Mirpur');

-- Insert Orders (2)
-- Order 1 by Jamal Bhuiyan (cust_id=1)
INSERT INTO Orders (cust_id, order_date, total_bill_taka) 
VALUES (1, '2025-10-24', 850);
-- Order 2 by Sabina Khatun (cust_id=2)
INSERT INTO Orders (cust_id, order_date, total_bill_taka) 
VALUES (2, '2025-10-25', 470);

-- Insert OrderDetails (3)
-- Details for Order 1 (Jamal bought 5kg Chal)
INSERT INTO OrderDetails (order_id, prod_id, quantity, price_per_unit_taka) 
VALUES (1, 1, 5, 70);
-- Details for Order 1 (Jamal bought 2kg Dal)
INSERT INTO OrderDetails (order_id, prod_id, quantity, price_per_unit_taka) 
VALUES (1, 2, 2, 130);
-- Details for Order 1 (Jamal bought 2L Tel)
INSERT INTO OrderDetails (order_id, prod_id, quantity, price_per_unit_taka) 
VALUES (1, 3, 2, 180);

-- Note: The dummy data inserts for OrderDetails (3) + Orders (2) + Customers (3) + Products (5) + Suppliers (2) = 15 total inserts.
