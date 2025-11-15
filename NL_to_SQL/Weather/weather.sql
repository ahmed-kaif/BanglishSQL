/*
================================================================
 SQL Schema Script for weather_monitor_db
================================================================
*/

CREATE TABLE IF NOT EXISTS Locations (
    location_id INTEGER PRIMARY KEY AUTOINCREMENT,
    city_name TEXT NOT NULL UNIQUE,
    latitude REAL NOT NULL,
    longitude REAL NOT NULL
);

CREATE TABLE IF NOT EXISTS Sensors (
    sensor_id INTEGER PRIMARY KEY AUTOINCREMENT,
    location_id INTEGER NOT NULL,
    sensor_type TEXT NOT NULL, -- e.g., Temperature, Humidity, Rain, AirQuality
    FOREIGN KEY (location_id) REFERENCES Locations(location_id) ON DELETE CASCADE,
    UNIQUE(location_id, sensor_type)
);

CREATE TABLE IF NOT EXISTS Readings (
    reading_id INTEGER PRIMARY KEY AUTOINCREMENT,
    sensor_id INTEGER NOT NULL,
    value REAL NOT NULL,
    timestamp DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sensor_id) REFERENCES Sensors(sensor_id) ON DELETE CASCADE
);

-- Optional: Indexes for faster lookups
CREATE INDEX IF NOT EXISTS idx_location_city ON Locations(city_name);
CREATE INDEX IF NOT EXISTS idx_sensor_location ON Sensors(location_id);
CREATE INDEX IF NOT EXISTS idx_sensor_type ON Sensors(sensor_type);
CREATE INDEX IF NOT EXISTS idx_reading_sensor ON Readings(sensor_id);
CREATE INDEX IF NOT EXISTS idx_reading_timestamp ON Readings(timestamp);


-- Sample Data for weather_monitor_db

-- Insert Locations (3)
INSERT INTO Locations (city_name, latitude, longitude) 
VALUES ('Dhaka', 23.8103, 90.4125);
INSERT INTO Locations (city_name, latitude, longitude) 
VALUES ('Rajshahi', 24.3745, 88.6042);
INSERT INTO Locations (city_name, latitude, longitude) 
VALUES ('Cox''s Bazar', 21.4272, 92.0058);

-- Insert Sensors (5)
-- Dhaka Sensors (loc_id=1)
INSERT INTO Sensors (location_id, sensor_type) 
VALUES (1, 'Temperature');
INSERT INTO Sensors (location_id, sensor_type) 
VALUES (1, 'Humidity');
-- Rajshahi Sensors (loc_id=2)
INSERT INTO Sensors (location_id, sensor_type) 
VALUES (2, 'Temperature');
INSERT INTO Sensors (location_id, sensor_type) 
VALUES (2, 'Rain');
-- Cox's Bazar Sensor (loc_id=3)
INSERT INTO Sensors (location_id, sensor_type) 
VALUES (3, 'Temperature');

-- Insert Readings (7)
-- Dhaka Temp (sensor_id=1)
INSERT INTO Readings (sensor_id, value, timestamp) 
VALUES (1, 34.5, '2025-10-25 10:00:00');
INSERT INTO Readings (sensor_id, value, timestamp) 
VALUES (1, 35.1, '2025-10-25 12:00:00');
-- Dhaka Humidity (sensor_id=2)
INSERT INTO Readings (sensor_id, value, timestamp) 
VALUES (2, 75.0, '2025-10-25 12:00:00');
-- Rajshahi Temp (sensor_id=3)
INSERT INTO Readings (sensor_id, value, timestamp) 
VALUES (3, 36.2, '2025-10-25 12:00:00');
INSERT INTO Readings (sensor_id, value, timestamp) 
VALUES (3, 33.8, '2025-10-24 12:00:00');
-- Rajshahi Rain (sensor_id=4)
INSERT INTO Readings (sensor_id, value, timestamp) 
VALUES (4, 0.0, '2025-10-25 12:00:00');
-- Cox's Bazar Temp (sensor_id=5)
INSERT INTO Readings (sensor_id, value, timestamp) 
VALUES (5, 31.5, '2025-10-25 12:00:00');

-- Total Inserts: 3 Locations + 5 Sensors + 7 Readings = 15
