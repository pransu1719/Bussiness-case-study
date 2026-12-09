/* =====================================================================
   PROJECT : SkyRoutes Profit Lab - Identifying Profitable Airline Routes
   FILE    : SkyRoutesAnalysis.sql
   DATABASE: MySQL 8.x  (also runs on PostgreSQL / SQLite with no change)
   DATASET : AirlineRoutesData.csv  (20,000 flights, Jan-Dec 2025)
   NOTE    : All money values are in Indian Rupees (INR)
   ===================================================================== */

-- ---------------------------------------------------------------------
-- STEP 0 : DATABASE + TABLE SETUP
-- ---------------------------------------------------------------------
CREATE DATABASE IF NOT EXISTS SkyRoutes;
USE SkyRoutes;

DROP TABLE IF EXISTS AirlineRoutesData;
CREATE TABLE AirlineRoutesData (
    FlightID           VARCHAR(12)   PRIMARY KEY,
    RouteCode          VARCHAR(8)    NOT NULL,
    Origin             CHAR(3)       NOT NULL,
    Destination        CHAR(3)       NOT NULL,
    FlightDate         DATE          NOT NULL,
    FlightDurationMins INT           NOT NULL,
    AircraftType       VARCHAR(20)   NOT NULL,
    SeatsAvailable     INT           NOT NULL,
    SeatsSold          INT           NOT NULL,
    Revenue            DECIMAL(14,2) NOT NULL,
    OperationalCost    DECIMAL(14,2) NOT NULL
);

-- Small lookup table (needed for Query 6 + the map: country + latitude/longitude)
DROP TABLE IF EXISTS Airports;
CREATE TABLE Airports (
    AirportCode CHAR(3)      PRIMARY KEY,
    City        VARCHAR(30),
    Country     VARCHAR(30),
    Latitude    DECIMAL(9,4),
    Longitude   DECIMAL(9,4)
);

/* IMPORT THE CSV FILES (use ONE of the two ways):
   (a) MySQL Workbench -> right-click table -> "Table Data Import Wizard" -> pick CSV
   (b) Or run these (change the path):
   LOAD DATA LOCAL INFILE 'C:/path/AirlineRoutesData.csv' INTO TABLE AirlineRoutesData
   FIELDS TERMINATED BY ',' LINES TERMINATED BY '\r\n' IGNORE 1 ROWS;
   LOAD DATA LOCAL INFILE 'C:/path/Airports.csv' INTO TABLE Airports
   FIELDS TERMINATED BY ',' LINES TERMINATED BY '\r\n' IGNORE 1 ROWS;
*/

-- Quick sanity check after import (should show 20000 rows, 13 airports)
SELECT COUNT(*) AS TotalFlights FROM AirlineRoutesData;
SELECT COUNT(*) AS TotalAirports FROM Airports;


-- ---------------------------------------------------------------------
-- QUERY 1 : Top 10 most frequent routes (by number of flights)
-- ---------------------------------------------------------------------
SELECT  RouteCode,
        COUNT(FlightID) AS TotalFlights
FROM    AirlineRoutesData
GROUP BY RouteCode
ORDER BY TotalFlights DESC
LIMIT 10;


-- ---------------------------------------------------------------------
-- QUERY 2 : Average revenue, cost and profit per route
--           (Profit = Revenue - OperationalCost)
-- ---------------------------------------------------------------------
SELECT  RouteCode,
        COUNT(FlightID)                              AS TotalFlights,
        ROUND(AVG(Revenue), 2)                       AS AvgRevenue,
        ROUND(AVG(OperationalCost), 2)               AS AvgCost,
        ROUND(AVG(Revenue - OperationalCost), 2)     AS AvgProfit
FROM    AirlineRoutesData
GROUP BY RouteCode
ORDER BY AvgProfit DESC;


-- ---------------------------------------------------------------------
-- QUERY 3 : Underperforming routes (average profit is NEGATIVE)
-- ---------------------------------------------------------------------
SELECT  RouteCode,
        COUNT(FlightID)                              AS TotalFlights,
        ROUND(AVG(Revenue), 2)                       AS AvgRevenue,
        ROUND(AVG(OperationalCost), 2)               AS AvgCost,
        ROUND(AVG(Revenue - OperationalCost), 2)     AS AvgProfit
FROM    AirlineRoutesData
GROUP BY RouteCode
HAVING  AVG(Revenue - OperationalCost) < 0
ORDER BY AvgProfit ASC;


-- ---------------------------------------------------------------------
-- QUERY 4 : Seat occupancy % for each route
--           Occupancy % = Total SeatsSold / Total SeatsAvailable * 100
-- ---------------------------------------------------------------------
SELECT  RouteCode,
        SUM(SeatsAvailable)                                        AS TotalSeatsAvailable,
        SUM(SeatsSold)                                             AS TotalSeatsSold,
        ROUND(SUM(SeatsSold) * 100.0 / SUM(SeatsAvailable), 2)     AS OccupancyPct
FROM    AirlineRoutesData
GROUP BY RouteCode
ORDER BY OccupancyPct DESC;


-- ---------------------------------------------------------------------
-- QUERY 5 : Monthly trend of profit per route
-- ---------------------------------------------------------------------
SELECT  RouteCode,
        SUBSTR(FlightDate, 1, 7)                     AS FlightMonth,   -- YYYY-MM
        COUNT(FlightID)                              AS TotalFlights,
        ROUND(SUM(Revenue - OperationalCost), 2)     AS TotalProfit
FROM    AirlineRoutesData
GROUP BY RouteCode, SUBSTR(FlightDate, 1, 7)
ORDER BY RouteCode, FlightMonth;


-- ---------------------------------------------------------------------
-- QUERY 6 : Domestic vs International profitability
--           Domestic = origin country and destination country are the same
-- ---------------------------------------------------------------------
SELECT  CASE WHEN ao.Country = ad.Country THEN 'Domestic'
             ELSE 'International' END                          AS RouteType,
        COUNT(f.FlightID)                                      AS TotalFlights,
        ROUND(SUM(f.Revenue), 2)                               AS TotalRevenue,
        ROUND(SUM(f.OperationalCost), 2)                       AS TotalCost,
        ROUND(SUM(f.Revenue - f.OperationalCost), 2)           AS TotalProfit,
        ROUND(AVG(f.Revenue - f.OperationalCost), 2)           AS AvgProfitPerFlight,
        ROUND(SUM(f.Revenue - f.OperationalCost) * 100.0
              / SUM(f.Revenue), 2)                             AS ProfitMarginPct
FROM    AirlineRoutesData f
JOIN    Airports ao ON f.Origin      = ao.AirportCode
JOIN    Airports ad ON f.Destination = ad.AirportCode
GROUP BY CASE WHEN ao.Country = ad.Country THEN 'Domestic'
              ELSE 'International' END;


-- ---------------------------------------------------------------------
-- QUERY 7 : Rank routes by revenue per minute of flight duration
-- ---------------------------------------------------------------------
SELECT  RouteCode,
        SUM(Revenue)                                           AS TotalRevenue,
        SUM(FlightDurationMins)                                AS TotalFlightMins,
        ROUND(SUM(Revenue) / SUM(FlightDurationMins), 2)       AS RevenuePerMinute,
        RANK() OVER (ORDER BY SUM(Revenue) / SUM(FlightDurationMins) DESC) AS RevPerMinRank
FROM    AirlineRoutesData
GROUP BY RouteCode
ORDER BY RevPerMinRank;
