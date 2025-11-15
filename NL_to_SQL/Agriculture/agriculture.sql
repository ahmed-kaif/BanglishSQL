/*
================================================================
 SQL Schema Script for agriculture_db
================================================================
*/

CREATE TABLE IF NOT EXISTS Farmers (
    farmer_id INTEGER PRIMARY KEY AUTOINCREMENT,
    farmer_name TEXT NOT NULL,
    village TEXT NOT NULL,
    phone TEXT UNIQUE
);

CREATE TABLE IF NOT EXISTS Crops (
    crop_id INTEGER PRIMARY KEY AUTOINCREMENT,
    crop_name TEXT NOT NULL UNIQUE,
    crop_season TEXT CHECK(crop_season IN ('Rabi', 'Kharif', 'All-Year')),
    crop_type TEXT -- e.g., Grain, Vegetable, Fiber
);

CREATE TABLE IF NOT EXISTS Plots (
    plot_id INTEGER PRIMARY KEY AUTOINCREMENT,
    farmer_id INTEGER NOT NULL,
    location TEXT NOT NULL, -- e.g., Uttor Para, Dokkhin Math
    area_bigha REAL NOT NULL CHECK(area_bigha > 0),
    FOREIGN KEY (farmer_id) REFERENCES Farmers(farmer_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Cultivations (
    cultivation_id INTEGER PRIMARY KEY AUTOINCREMENT,
    plot_id INTEGER NOT NULL,
    crop_id INTEGER NOT NULL,
    cultivation_year INTEGER NOT NULL,
    yield_kg REAL, -- Yield in kilograms
    FOREIGN KEY (plot_id) REFERENCES Plots(plot_id) ON DELETE CASCADE,
    FOREIGN KEY (crop_id) REFERENCES Crops(crop_id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS Fertilizers (
    fert_id INTEGER PRIMARY KEY AUTOINCREMENT,
    fert_name TEXT NOT NULL UNIQUE,
    fert_type TEXT -- e.g., N, P, K, Mixed
);

CREATE TABLE IF NOT EXISTS FertilizerUsage (
    usage_id INTEGER PRIMARY KEY AUTOINCREMENT,
    cultivation_id INTEGER NOT NULL,
    fert_id INTEGER NOT NULL,
    amount_kg REAL NOT NULL CHECK(amount_kg > 0),
    FOREIGN KEY (cultivation_id) REFERENCES Cultivations(cultivation_id) ON DELETE CASCADE,
    FOREIGN KEY (fert_id) REFERENCES Fertilizers(fert_id) ON DELETE RESTRICT
);

-- Optional: Indexes for faster lookups
CREATE INDEX IF NOT EXISTS idx_farmer_village ON Farmers(village);
CREATE INDEX IF NOT EXISTS idx_crop_season ON Crops(crop_season);
CREATE INDEX IF NOT EXISTS idx_plot_farmer ON Plots(farmer_id);
CREATE INDEX IF NOT EXISTS idx_cultivation_plot ON Cultivations(plot_id);
CREATE INDEX IF NOT EXISTS idx_cultivation_crop ON Cultivations(crop_id);
CREATE INDEX IF NOT EXISTS idx_usage_cultivation ON FertilizerUsage(cultivation_id);
CREATE INDEX IF NOT EXISTS idx_usage_fert ON FertilizerUsage(fert_id);


-- Sample Data for agriculture_db

-- Insert Farmers (5)
INSERT INTO Farmers (farmer_name, village, phone) 
VALUES ('Abdul Hasan', 'Bogura', '01711111111');
INSERT INTO Farmers (farmer_name, village, phone) 
VALUES ('Korim Sheikh', 'Rajshahi', '01722222222');
INSERT INTO Farmers (farmer_name, village, phone) 
VALUES ('Rahima Begum', 'Bogura', '01733333333');
INSERT INTO Farmers (farmer_name, village, phone) 
VALUES ('Mofiz Uddin', 'Pabna', '01744444444');
INSERT INTO Farmers (farmer_name, village, phone) 
VALUES ('Alomgir Hossain', 'Rajshahi', '01755555555');

-- Insert Crops (4)
INSERT INTO Crops (crop_name, crop_season, crop_type) 
VALUES ('Dhan', 'Kharif', 'Grain');
INSERT INTO Crops (crop_name, crop_season, crop_type) 
VALUES ('Alu', 'Rabi', 'Vegetable');
INSERT INTO Crops (crop_name, crop_season, crop_type) 
VALUES ('Paat', 'Kharif', 'Fiber');
INSERT INTO Crops (crop_name, crop_season, crop_type) 
VALUES ('Gom', 'Rabi', 'Grain');

-- Insert Fertilizers (2)
INSERT INTO Fertilizers (fert_name, fert_type) VALUES ('Urea', 'N');
INSERT INTO Fertilizers (fert_name, fert_type) VALUES ('TSP', 'P');

-- Insert Plots (4)
-- Abdul Hasan (farmer_id=1) has 2 plots
INSERT INTO Plots (farmer_id, location, area_bigha) 
VALUES (1, 'Uttor Para', 5);
INSERT INTO Plots (farmer_id, location, area_bigha) 
VALUES (1, 'Dokkhin Math', 3);
-- Korim Sheikh (farmer_id=2) has 1 plot
INSERT INTO Plots (farmer_id, location, area_bigha) 
VALUES (2, 'Poshchim Para', 10);
-- Rahima Begum (farmer_id=3) has 1 plot
INSERT INTO Plots (farmer_id, location, area_bigha) 
VALUES (3, 'Majh Para', 4);

-- Insert Cultivations (2)
-- Abdul Hasan's Plot 1 (plot_id=1) has Dhan (crop_id=1)
INSERT INTO Cultivations (plot_id, crop_id, cultivation_year, yield_kg) 
VALUES (1, 1, 2024, 1200);
-- Korim Sheikh's Plot 3 (plot_id=3) has Alu (crop_id=2)
INSERT INTO Cultivations (plot_id, crop_id, cultivation_year, yield_kg) 
VALUES (3, 2, 2024, 5000);
