/*
================================================================
 SQL Schema Script for pharmacy_db
================================================================
*/

CREATE TABLE IF NOT EXISTS Medicines (
    medicine_id INTEGER PRIMARY KEY AUTOINCREMENT,
    trade_name TEXT NOT NULL,
    generic_name TEXT NOT NULL,
    manufacturer TEXT NOT NULL,
    price_taka REAL NOT NULL CHECK(price_taka > 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK(stock_quantity >= 0)
);

CREATE TABLE IF NOT EXISTS Suppliers (
    supplier_id INTEGER PRIMARY KEY AUTOINCREMENT,
    supplier_name TEXT NOT NULL UNIQUE,
    phone TEXT NOT NULL UNIQUE,
    city TEXT
);

CREATE TABLE IF NOT EXISTS Customers (
    customer_id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_name TEXT NOT NULL,
    phone TEXT,
    city TEXT
);

CREATE TABLE IF NOT EXISTS Sales (
    sale_id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_id INTEGER,
    sale_date DATE NOT NULL DEFAULT CURRENT_DATE,
    total_amount_taka REAL NOT NULL CHECK(total_amount_taka >= 0),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS SaleDetails (
    sale_detail_id INTEGER PRIMARY KEY AUTOINCREMENT,
    sale_id INTEGER NOT NULL,
    medicine_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK(quantity > 0),
    price_per_unit REAL NOT NULL CHECK(price_per_unit > 0),
    FOREIGN KEY (sale_id) REFERENCES Sales(sale_id) ON DELETE CASCADE,
    FOREIGN KEY (medicine_id) REFERENCES Medicines(medicine_id) ON DELETE RESTRICT
);

-- Junction table for Many-to-Many relationship between Medicines and Suppliers
CREATE TABLE IF NOT EXISTS MedicineSuppliers (
    medicine_id INTEGER NOT NULL,
    supplier_id INTEGER NOT NULL,
    PRIMARY KEY (medicine_id, supplier_id),
    FOREIGN KEY (medicine_id) REFERENCES Medicines(medicine_id) ON DELETE CASCADE,
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id) ON DELETE CASCADE
);

-- Optional: Indexes for faster lookups
CREATE INDEX IF NOT EXISTS idx_medicine_trade_name ON Medicines(trade_name);
CREATE INDEX IF NOT EXISTS idx_medicine_manufacturer ON Medicines(manufacturer);
CREATE INDEX IF NOT EXISTS idx_sale_customer ON Sales(customer_id);
CREATE INDEX IF NOT EXISTS idx_saledetail_sale ON SaleDetails(sale_id);
CREATE INDEX IF NOT EXISTS idx_saledetail_medicine ON SaleDetails(medicine_id);

-- Sample Data for pharmacy_db

-- Insert Medicines (5)
INSERT INTO Medicines (trade_name, generic_name, manufacturer, price_taka, stock_quantity) 
VALUES ('Napa Extra', 'Paracetamol + Caffeine', 'Beximco', 3.00, 500);
INSERT INTO Medicines (trade_name, generic_name, manufacturer, price_taka, stock_quantity) 
VALUES ('Seclo 20', 'Omeprazole', 'Square', 7.00, 300);
INSERT INTO Medicines (trade_name, generic_name, manufacturer, price_taka, stock_quantity) 
VALUES ('Fexo 120', 'Fexofenadine', 'Square', 8.50, 150);
INSERT INTO Medicines (trade_name, generic_name, manufacturer, price_taka, stock_quantity) 
VALUES ('Monas 10', 'Montelukast', 'Incepta', 15.00, 100);
INSERT INTO Medicines (trade_name, generic_name, manufacturer, price_taka, stock_quantity) 
VALUES ('Alatrol 10', 'Cetirizine', 'Square', 2.00, 400);

-- Insert Suppliers (2)
INSERT INTO Suppliers (supplier_name, phone, city) 
VALUES ('Lazz Pharma', '01711111111', 'Dhaka');
INSERT INTO Suppliers (supplier_name, phone, city) 
VALUES ('Oushodhori Ltd.', '01822222222', 'Rajshahi');

-- Insert Customers (3)
INSERT INTO Customers (customer_name, phone, city) 
VALUES ('Ali Ahmed', '01933333333', 'Dhaka');
INSERT INTO Customers (customer_name, phone, city) 
VALUES ('Rina Begum', '01644444444', 'Rajshahi');
INSERT INTO Customers (customer_name, phone, city) 
VALUES ('Kamal Hossain', '01555555555', 'Dhaka');

-- Insert Sales (2)
-- Sale 1 for Ali Ahmed (customer_id=1)
INSERT INTO Sales (customer_id, sale_date, total_amount_taka) 
VALUES (1, '2025-10-24', 30.00);
-- Sale 2 for Rina Begum (customer_id=2)
INSERT INTO Sales (customer_id, sale_date, total_amount_taka) 
VALUES (2, '2025-10-25', 74.00);

-- Insert SaleDetails (3)
-- Details for Sale 1 (Ali Ahmed bought 10 Napa Extra)
INSERT INTO SaleDetails (sale_id, medicine_id, quantity, price_per_unit) 
VALUES (1, 1, 10, 3.00);
-- Details for Sale 2 (Rina Begum bought 10 Seclo)
INSERT INTO SaleDetails (sale_id, medicine_id, quantity, price_per_unit) 
VALUES (2, 2, 10, 7.00);
-- Details for Sale 2 (Rina Begum also bought 2 Alatrol)
INSERT INTO SaleDetails (sale_id, medicine_id, quantity, price_per_unit) 
VALUES (2, 5, 2, 2.00);
