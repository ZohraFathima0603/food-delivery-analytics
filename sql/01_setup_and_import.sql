CREATE DATABASE IF NOT EXISTS food_delivery_db;
USE food_delivery_db;

DROP TABLE IF EXISTS deliveries;

CREATE TABLE deliveries (
    Order_ID INT PRIMARY KEY,
    Distance_km DECIMAL(6,2),
    Weather VARCHAR(20),
    Traffic_Level VARCHAR(20),
    Time_of_Day VARCHAR(20),
    Vehicle_Type VARCHAR(20),
    Preparation_Time_min INT,
    Courier_Experience_yrs INT,
    Delivery_Time_min INT,
    Transit_Time_min INT,
    Distance_Bucket VARCHAR(30),
    SLA_Status VARCHAR(20)
);

SELECT COUNT(*) FROM deliveries;