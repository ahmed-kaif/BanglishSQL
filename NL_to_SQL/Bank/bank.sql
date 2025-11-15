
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

-- SQL INSERT Statements for bank_db
-- Total: 20 Inserts

-- Populate BankCustomers (8)
INSERT INTO BankCustomers (cust_id, name, address, nid_no) VALUES (101, 'Abul Mia', 'Mirpur, Dhaka', '1980123456789');
INSERT INTO BankCustomers (cust_id, name, address, nid_no) VALUES (102, 'Rahima', 'Gulshan, Dhaka', '1990987654321');
INSERT INTO BankCustomers (cust_id, name, address, nid_no) VALUES (103, 'Kamal', 'Motijheel, Dhaka', '1985111111111');
INSERT INTO BankCustomers (cust_id, name, address, nid_no) VALUES (104, 'Salma', 'Rajshahi', '1992222222222');
INSERT INTO BankCustomers (cust_id, name, address, nid_no) VALUES (105, 'Babul', 'Mirpur, Dhaka', '1975333333333');
INSERT INTO BankCustomers (cust_id, name, address, nid_no) VALUES (106, 'Fatima', 'Uttara, Dhaka', '1998444444444');
INSERT INTO BankCustomers (cust_id, name, address, nid_no) VALUES (107, 'Test Customer', 'Test Address', '0000000000000'); -- For DELETE
INSERT INTO BankCustomers (cust_id, name, address, nid_no) VALUES (108, 'Inactive Customer', 'No Address', '1111111111111'); -- For nested query

-- Populate Accounts (8)
INSERT INTO Accounts (acc_no, cust_id, acc_type, balance) VALUES ('10001', 101, 'Savings', 150000);
INSERT INTO Accounts (acc_no, cust_id, acc_type, balance) VALUES ('10002', 102, 'Current', 750000);
INSERT INTO Accounts (acc_no, cust_id, acc_type, balance) VALUES ('10003', 103, 'Savings', 45000);
INSERT INTO Accounts (acc_no, cust_id, acc_type, balance) VALUES ('10004', 104, 'Savings', 820000);
INSERT INTO Accounts (acc_no, cust_id, acc_type, balance) VALUES ('10005', 105, 'Current', 22000);
INSERT INTO Accounts (acc_no, cust_id, acc_type, balance) VALUES ('10006', 106, 'Savings', 510000);
INSERT INTO Accounts (acc_no, cust_id, acc_type, balance) VALUES ('10007', 101, 'Current', 30000);
INSERT INTO Accounts (acc_no, cust_id, acc_type, balance) VALUES ('10008', 107, 'Savings', 500); -- For DELETE

-- Populate Transactions (4)
INSERT INTO Transactions (trans_id, acc_no, amount, trans_type, trans_date) VALUES (501, '10001', 50000, 'Deposit', '2025-10-01');
INSERT INTO Transactions (trans_id, acc_no, amount, trans_type, trans_date) VALUES (502, '10002', 100000, 'Deposit', '2025-10-02');
INSERT INTO Transactions (trans_id, acc_no, amount, trans_type, trans_date) VALUES (503, '10001', 10000, 'Withdrawal', '2025-10-05');
INSERT INTO Transactions (trans_id, acc_no, amount, trans_type, trans_date) VALUES (504, '10003', 2000, 'Deposit', '2025-10-10');
