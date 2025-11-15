/*
================================================================
 SQL Schema Script for fashion_store_db
================================================================
*/

CREATE TABLE IF NOT EXISTS Customers (
    cust_id INTEGER PRIMARY KEY AUTOINCREMENT,
    c_name TEXT NOT NULL,
    phone TEXT NOT NULL UNIQUE,
    loyalty_points INTEGER DEFAULT 0
);

CREATE TABLE IF NOT EXISTS Stores (
    store_id INTEGER PRIMARY KEY AUTOINCREMENT,
    location TEXT NOT NULL UNIQUE,
    manager_name TEXT
);

CREATE TABLE IF NOT EXISTS Products (
    prod_id INTEGER PRIMARY KEY AUTOINCREMENT,
    p_name TEXT NOT NULL UNIQUE,
    category TEXT NOT NULL,
    price_taka REAL NOT NULL CHECK(price_taka > 0)
);

CREATE TABLE IF NOT EXISTS Inventory (
    inventory_id INTEGER PRIMARY KEY AUTOINCREMENT,
    prod_id INTEGER NOT NULL,
    store_id INTEGER NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK(stock_quantity >= 0),
    FOREIGN KEY (prod_id) REFERENCES Products(prod_id) ON DELETE CASCADE,
    FOREIGN KEY (store_id) REFERENCES Stores(store_id) ON DELETE CASCADE,
    UNIQUE(prod_id, store_id)
);

CREATE TABLE IF NOT EXISTS Sales (
    sale_id INTEGER PRIMARY KEY AUTOINCREMENT,
    cust_id INTEGER,
    store_id INTEGER NOT NULL,
    sale_date DATE NOT NULL DEFAULT CURRENT_DATE,
    total_bill_taka REAL NOT NULL CHECK(total_bill_taka >= 0),
    FOREIGN KEY (cust_id) REFERENCES Customers(cust_id) ON DELETE SET NULL,
    FOREIGN KEY (store_id) REFERENCES Stores(store_id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS SaleDetails (
    sale_detail_id INTEGER PRIMARY KEY AUTOINCREMENT,
    sale_id INTEGER NOT NULL,
    prod_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK(quantity > 0),
    price_per_unit REAL NOT NULL CHECK(price_per_unit > 0),
    FOREIGN KEY (sale_id) REFERENCES Sales(sale_id) ON DELETE CASCADE,
    FOREIGN KEY (prod_id) REFERENCES Products(prod_id) ON DELETE RESTRICT
);

-- Optional: Indexes
CREATE INDEX IF NOT EXISTS idx_product_category ON Products(category);
CREATE INDEX IF NOT EXISTS idx_inventory_product ON Inventory(prod_id);
CREATE INDEX IF NOT EXISTS idx_inventory_store ON Inventory(store_id);
CREATE INDEX IF NOT EXISTS idx_sales_customer ON Sales(cust_id);
CREATE INDEX IF NOT EXISTS idx_sales_store ON Sales(store_id);
CREATE INDEX IF NOT EXISTS idx_saledetail_sale ON SaleDetails(sale_id);
CREATE INDEX IF NOT EXISTS idx_saledetail_product ON SaleDetails(prod_id);


-- Sample Data for fashion_store_db

-- Insert Customers (3)
INSERT INTO Customers (c_name, phone, loyalty_points) 
VALUES ('Afia Rahman', '01711111111', 120);
INSERT INTO Customers (c_name, phone, loyalty_points) 
VALUES ('Borna Ahmed', '01822222222', 50);
INSERT INTO Customers (c_name, phone, loyalty_points) 
VALUES ('Chowdhury Hasan', '01933333333', 0);

-- Insert Stores (2)
INSERT INTO Stores (location, manager_name) 
VALUES ('Gulshan Outlet', 'Mr. Sajjad');
INSERT INTO Stores (location, manager_name) 
VALUES ('New Market Branch', 'Ms. Tania');

-- Insert Products (4)
INSERT INTO Products (p_name, category, price_taka) 
VALUES ('Silk Saree', 'Saree', 4500);
INSERT INTO Products (p_name, category, price_taka) 
VALUES ('Cotton Panjabi', 'Panjabi', 3000);
INSERT INTO Products (p_name, category, price_taka) 
VALUES ('Leather Sandal', 'Shoe', 2500);
INSERT INTO Products (p_name, category, price_taka) 
VALUES ('Embroidered Kurti', 'Kurti', 1800);

-- Insert Inventory (3)
-- Silk Saree (prod_id=1) at Gulshan Outlet (store_id=1)
INSERT INTO Inventory (prod_id, store_id, stock_quantity) 
VALUES (1, 1, 50);
-- Cotton Panjabi (prod_id=2) at Gulshan Outlet (store_id=1)
INSERT INTO Inventory (prod_id, store_id, stock_quantity) 
VALUES (2, 1, 100);
-- Silk Saree (prod_id=1) at New Market Branch (store_id=2)
INSERT INTO Inventory (prod_id, store_id, stock_quantity) 
VALUES (1, 2, 30);

-- Insert Sales (1)
-- Sale 1 by Afia Rahman (cust_id=1) at Gulshan Outlet (store_id=1)
INSERT INTO Sales (cust_id, store_id, sale_date, total_bill_taka) 
VALUES (1, 1, '2025-10-24', 6300);

-- Insert SaleDetails (2)
-- Details for Sale 1: 1 Silk Saree
INSERT INTO SaleDetails (sale_id, prod_id, quantity, price_per_unit) 
VALUES (1, 1, 1, 4500);
-- Details for Sale 1: 1 Embroidered Kurti
INSERT INTO SaleDetails (sale_id, prod_id, quantity, price_per_unit) 
VALUES (1, 4, 1, 1800);

-- Total Inserts: 3 Customers + 2 Stores + 4 Products + 3 Inventory + 1 Sale + 2 SaleDetails = 15
