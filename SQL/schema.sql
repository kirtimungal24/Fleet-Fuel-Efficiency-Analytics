CREATE DATABASE fleet_fuel_efficiency;
USE fleet_fuel_efficiency;

CREATE TABLE ships (
    ship_id INT PRIMARY KEY,
    ship_name VARCHAR(100),
    ship_class VARCHAR(50),
    capacity_tons INT,
    engine_type VARCHAR(50),
    build_year INT
);

CREATE TABLE ports (
    port_id INT PRIMARY KEY,
    port_name VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE voyages (
    voyage_id INT PRIMARY KEY,
    ship_id INT,
    departure_port_id INT,
    arrival_port_id INT,
    departure_date DATE,
    arrival_date DATE,
    distance_nm INT,
    average_speed_knots DECIMAL(5,2),

    FOREIGN KEY (ship_id)
        REFERENCES ships(ship_id),

    FOREIGN KEY (departure_port_id)
        REFERENCES ports(port_id),

    FOREIGN KEY (arrival_port_id)
        REFERENCES ports(port_id)
);

USE fleet_fuel_efficiency;
SHOW TABLES;

CREATE TABLE fuel_logs (
    fuel_log_id INT PRIMARY KEY,
    voyage_id INT,
    ship_id INT,
    fuel_consumed_tons DECIMAL(10,2),
    fuel_price_per_ton DECIMAL(10,2),
    log_date DATE,

    FOREIGN KEY (voyage_id)
        REFERENCES voyages(voyage_id),

    FOREIGN KEY (ship_id)
        REFERENCES ships(ship_id)
);

CREATE TABLE weather (
    voyage_id INT PRIMARY KEY,
    weather_condition VARCHAR(30),
    wave_height_m DECIMAL(5,2),
    wind_speed_kmh DECIMAL(5,2),
    temperature_c DECIMAL(5,2),

    FOREIGN KEY (voyage_id)
        REFERENCES voyages(voyage_id)
);

CREATE TABLE engines (
    ship_id INT PRIMARY KEY,
    engine_type VARCHAR(50),
    engine_efficiency_percent DECIMAL(5,2),
    running_hours INT,
    horsepower INT,

    FOREIGN KEY (ship_id)
        REFERENCES ships(ship_id)
);

CREATE TABLE maintenance (
    maintenance_id INT PRIMARY KEY,
    ship_id INT,
    maintenance_type VARCHAR(100),
    maintenance_date DATE,
    maintenance_cost DECIMAL(12,2),
    status VARCHAR(30),

    FOREIGN KEY (ship_id)
        REFERENCES ships(ship_id)
);

CREATE TABLE emissions (
    emission_id INT PRIMARY KEY,
    voyage_id INT,
    ship_id INT,
    co2_emissions_tons DECIMAL(10,2),
    nox_emissions_tons DECIMAL(10,2),
    sox_emissions_tons DECIMAL(10,2),
    record_date DATE,

    FOREIGN KEY (voyage_id)
        REFERENCES voyages(voyage_id),

    FOREIGN KEY (ship_id)
        REFERENCES ships(ship_id)
);

USE fleet_fuel_efficiency;
SHOW TABLES;

USE fleet_fuel_efficiency;
SELECT COUNT(*) AS Ships FROM ships;
SELECT COUNT(*) AS Ports FROM ports;
SELECT COUNT(*) AS Voyages FROM voyages;
SELECT COUNT(*) AS Fuel_Logs FROM fuel_logs;
SELECT COUNT(*) AS Weather FROM weather;
SELECT COUNT(*) AS Engines FROM engines;
SELECT COUNT(*) AS Maintenance FROM maintenance;
SELECT COUNT(*) AS Emissions FROM emissions;

SELECT * FROM ships LIMIT 5;
SELECT * FROM voyages LIMIT 5;
SELECT * FROM fuel_logs LIMIT 5;