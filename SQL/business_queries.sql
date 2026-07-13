USE fleet_fuel_efficiency;
-- Query 1 : Total Fuel Consumption by Ship
SELECT
    s.ship_name,
    s.ship_class,
    ROUND(SUM(f.fuel_consumed_tons),2) AS Total_Fuel_Consumed
FROM ships s
JOIN fuel_logs f
ON s.ship_id = f.ship_id
GROUP BY
    s.ship_name,
    s.ship_class
ORDER BY Total_Fuel_Consumed DESC;

-- Query 2 : Fuel Cost by Ship
SELECT
    s.ship_name,
    ROUND(
        SUM(f.fuel_consumed_tons * f.fuel_price_per_ton),
        2
    ) AS Total_Fuel_Cost
FROM ships s
JOIN fuel_logs f
ON s.ship_id = f.ship_id
GROUP BY s.ship_name
ORDER BY Total_Fuel_Cost DESC;

-- Query 3 : Fuel Consumption by Ship Class
SELECT
    s.ship_class,
    ROUND(SUM(f.fuel_consumed_tons),2) AS Fuel_Consumed
FROM ships s
JOIN fuel_logs f
ON s.ship_id = f.ship_id
GROUP BY s.ship_class
ORDER BY Fuel_Consumed DESC;

-- Query 4 : Average Fuel Consumption per Voyage
SELECT
    voyage_id,
    ROUND(AVG(fuel_consumed_tons),2) AS Average_Fuel
FROM fuel_logs
GROUP BY voyage_id
ORDER BY Average_Fuel DESC;

-- Query 5 : Longest Voyages
SELECT
    v.voyage_id,
    s.ship_name,
    v.distance_nm,
    v.average_speed_knots
FROM voyages v
JOIN ships s
ON v.ship_id = s.ship_id
ORDER BY v.distance_nm DESC
LIMIT 20;

-- Query 6 : Fuel Efficiency (Fuel per Nautical Mile)
SELECT
    s.ship_name,
    ROUND(SUM(f.fuel_consumed_tons),2) AS Total_Fuel,
    ROUND(SUM(v.distance_nm),2) AS Total_Distance,
    ROUND(
        SUM(f.fuel_consumed_tons) / SUM(v.distance_nm),
        4
    ) AS Fuel_Per_NM
FROM ships s
JOIN voyages v
ON s.ship_id = v.ship_id
JOIN fuel_logs f
ON v.voyage_id = f.voyage_id
GROUP BY s.ship_name
ORDER BY Fuel_Per_NM ASC;

-- Query 7 : CO₂ Emissions by Ship
SELECT
    s.ship_name,
    ROUND(SUM(e.co2_emissions_tons),2) AS Total_CO2
FROM ships s
JOIN emissions e
ON s.ship_id = e.ship_id
GROUP BY s.ship_name
ORDER BY Total_CO2 DESC;

-- Query 8 : Fuel Consumption by Weather
SELECT
    w.weather_condition,
    ROUND(AVG(f.fuel_consumed_tons),2) AS Average_Fuel
FROM weather w
JOIN fuel_logs f
ON w.voyage_id = f.voyage_id
GROUP BY w.weather_condition
ORDER BY Average_Fuel DESC;

-- Query 9 : Maintenance Cost Analysis
SELECT
    maintenance_type,
    COUNT(*) AS Total_Jobs,
    ROUND(SUM(maintenance_cost),2) AS Total_Cost,
    ROUND(AVG(maintenance_cost),2) AS Average_Cost
FROM maintenance
GROUP BY maintenance_type
ORDER BY Total_Cost DESC;

-- Query 10 : Maintenance Cost by Ship
SELECT
    s.ship_name,
    ROUND(SUM(m.maintenance_cost),2) AS Total_Maintenance_Cost
FROM ships s
JOIN maintenance m
ON s.ship_id = m.ship_id
GROUP BY s.ship_name
ORDER BY Total_Maintenance_Cost DESC;

-- Query 11 : Departures by Port
SELECT
    p.port_name,
    COUNT(v.voyage_id) AS Total_Departures
FROM ports p
JOIN voyages v
ON p.port_id = v.departure_port_id
GROUP BY p.port_name
ORDER BY Total_Departures DESC;

-- Query 12 : Arrivals by Port
SELECT
    p.port_name,
    COUNT(v.voyage_id) AS Total_Arrivals
FROM ports p
JOIN voyages v
ON p.port_id = v.arrival_port_id
GROUP BY p.port_name
ORDER BY Total_Arrivals DESC;

-- Query 13 : Average Speed by Ship Class
SELECT
    s.ship_class,
    ROUND(AVG(v.average_speed_knots),2) AS Average_Speed
FROM ships s
JOIN voyages v
ON s.ship_id = v.ship_id
GROUP BY s.ship_class
ORDER BY Average_Speed DESC;

-- Query 14 : Engine Efficiency
SELECT
    s.ship_name,
    e.engine_type,
    e.engine_efficiency_percent,
    e.running_hours,
    e.horsepower
FROM ships s
JOIN engines e
ON s.ship_id = e.ship_id
ORDER BY e.engine_efficiency_percent DESC;

-- Query 15 : Monthly Fuel Consumption
SELECT
    YEAR(log_date) AS Year,
    MONTH(log_date) AS Month,
    ROUND(SUM(fuel_consumed_tons),2) AS Total_Fuel
FROM fuel_logs
GROUP BY
    YEAR(log_date),
    MONTH(log_date)
ORDER BY
    Year,
    Month;