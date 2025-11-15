
/*
--------------------------------
-- Database: inventory_db
--------------------------------
*/
CREATE TABLE IF NOT EXISTS InventoryProducts (
    prod_id INTEGER PRIMARY KEY,
    p_name TEXT NOT NULL,
    p_category TEXT NOT NULL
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


-- SQL INSERT Statements for inventory_db
-- Total: 20 Inserts

-- Populate InventoryProducts (8)
INSERT INTO InventoryProducts (prod_id, p_name, p_category) VALUES (101, 'Laptop', 'Electronics');
INSERT INTO InventoryProducts (prod_id, p_name, p_category) VALUES (102, 'Mobile Phone', 'Electronics');
INSERT INTO InventoryProducts (prod_id, p_name, p_category) VALUES (103, 'Mouse', 'Accessories');
INSERT INTO InventoryProducts (prod_id, p_name, p_category) VALUES (104, 'Keyboard', 'Accessories');
INSERT INTO InventoryProducts (prod_id, p_name, p_category) VALUES (105, 'Headphone', 'Electronics');
INSERT INTO InventoryProducts (prod_id, p_name, p_category) VALUES (106, 'T-Shirt', 'Apparel');
INSERT INTO InventoryProducts (prod_id, p_name, p_category) VALUES (107, 'Unstocked Item', 'Misc'); -- For nested query
INSERT INTO InventoryProducts (prod_id, p_name, p_category) VALUES (108, 'Test Product', 'Test'); -- For DELETE

-- Populate Warehouses (4)
INSERT INTO Warehouses (w_id, w_location) VALUES (1, 'Gazipur');
INSERT INTO Warehouses (w_id, w_location) VALUES (2, 'Rajshahi');
INSERT INTO Warehouses (w_id, w_location) VALUES (3, 'Empty Warehouse', 'Sylhet'); -- For nested query
INSERT INTO Warehouses (w_id, w_location) VALUES (4, 'Test Warehouse', 'Test'); -- For DELETE

-- Populate Stock (8)
INSERT INTO Stock (stock_id, prod_id, w_id, quantity_on_hand) VALUES (501, 101, 1, 50);
INSERT INTO Stock (stock_id, prod_id, w_id, quantity_on_hand) VALUES (502, 102, 1, 120);
INSERT INTO Stock (stock_id, prod_id, w_id, quantity_on_hand) VALUES (503, 103, 2, 200);
INSERT INTO Stock (stock_id, prod_id, w_id, quantity_on_hand) VALUES (504, 101, 2, 30);
INSERT INTO Stock (stock_id, prod_id, w_id, quantity_on_hand) VALUES (505, 104, 1, 150);
INSERT INTO Stock (stock_id, prod_id, w_id, quantity_on_hand) VALUES (506, 106, 2, 300);
INSERT INTO Stock (stock_id, prod_id, w_id, quantity_on_hand) VALUES (507, 103, 1, 5); -- Low stock
INSERT INTO Stock (stock_id, prod_id, w_id, quantity_on_hand) VALUES (508, 108, 4, 10); -- For DELETE
