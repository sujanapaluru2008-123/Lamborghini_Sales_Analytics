-- ==========================================================
-- Lamborghini Sales Analysis using SQL
-- Database : retail_sales_db
-- Table    : lamborghini_sales
-- ==========================================================

-- =========================
-- BASIC EXPLORATION
-- =========================

-- Query 1 : Display all records
SELECT * FROM lamborghini_sales;

-- Query 2 : Count total records
SELECT COUNT(*) AS Total_Records
FROM lamborghini_sales;

-- Query 3 : View table structure
DESCRIBE lamborghini_sales;

-- Query 4 : Display unique models
SELECT DISTINCT Model
FROM lamborghini_sales;

-- Query 5 : Display unique regions
SELECT DISTINCT Region
FROM lamborghini_sales;

-- =========================
-- SALES ANALYSIS
-- =========================

-- Query 6 : Total sales by model
SELECT Model,
SUM(`Sales Volume`) AS Total_Sales
FROM lamborghini_sales
GROUP BY Model
ORDER BY Total_Sales DESC;

-- Query 7 : Total sales by year
SELECT Year,
SUM(`Sales Volume`) AS Total_Sales
FROM lamborghini_sales
GROUP BY Year
ORDER BY Year;

-- Query 8 : Total sales by region
SELECT Region,
SUM(`Sales Volume`) AS Total_Sales
FROM lamborghini_sales
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Query 9 : Average sales by model
SELECT Model,
AVG(`Sales Volume`) AS Average_Sales
FROM lamborghini_sales
GROUP BY Model
ORDER BY Average_Sales DESC;

-- Query 10 : Top selling model
SELECT Model,
SUM(`Sales Volume`) AS Total_Sales
FROM lamborghini_sales
GROUP BY Model
ORDER BY Total_Sales DESC
LIMIT 1;

-- =========================
-- PRICE ANALYSIS
-- =========================

-- Query 11 : Highest base price
SELECT MAX(`Base Price (USD)`) AS Highest_Price
FROM lamborghini_sales;

-- Query 12 : Lowest base price
SELECT MIN(`Base Price (USD)`) AS Lowest_Price
FROM lamborghini_sales;

-- Query 13 : Average base price
SELECT AVG(`Base Price (USD)`) AS Average_Price
FROM lamborghini_sales;

-- Query 14 : Most expensive model
SELECT Model,
`Base Price (USD)`
FROM lamborghini_sales
ORDER BY `Base Price (USD)` DESC
LIMIT 1;

-- Query 15 : Least expensive model
SELECT Model,
`Base Price (USD)`
FROM lamborghini_sales
ORDER BY `Base Price (USD)` ASC
LIMIT 1;

-- =========================
-- HORSEPOWER ANALYSIS
-- =========================

-- Query 16 : Average horsepower
SELECT AVG(Horsepower) AS Average_Horsepower
FROM lamborghini_sales;

-- Query 17 : Highest horsepower
SELECT Model,
Horsepower
FROM lamborghini_sales
ORDER BY Horsepower DESC
LIMIT 1;

-- Query 18 : Cars with horsepower greater than 700
SELECT *
FROM lamborghini_sales
WHERE Horsepower > 700;

-- Query 19 : Cars with horsepower between 600 and 700
SELECT *
FROM lamborghini_sales
WHERE Horsepower BETWEEN 600 AND 700;

-- =========================
-- FILTERING
-- =========================

-- Query 20 : Cars sold in 2025
SELECT *
FROM lamborghini_sales
WHERE Year = 2025;

-- Query 21 : Cars sold in EMEA region
SELECT *
FROM lamborghini_sales
WHERE Region = 'EMEA';

-- Query 22 : Total gasoline vehicle sales
SELECT SUM(`Sales Volume`) AS Gasoline_Sales
FROM lamborghini_sales
WHERE `Fuel Type`='Gasoline';

-- Query 23 : Number of turbo cars
SELECT COUNT(*) AS Turbo_Cars
FROM lamborghini_sales
WHERE `Turbo (Yes/No)`='Yes';

-- =========================
-- GROUP BY ANALYSIS
-- =========================

-- Query 24 : Average price by region
SELECT Region,
AVG(`Base Price (USD)`) AS Average_Price
FROM lamborghini_sales
GROUP BY Region;

-- Query 25 : Number of models in each region
SELECT Region,
COUNT(DISTINCT Model) AS Number_of_Models
FROM lamborghini_sales
GROUP BY Region;

-- Query 26 : Sales by year and region
SELECT Year,
Region,
SUM(`Sales Volume`) AS Total_Sales
FROM lamborghini_sales
GROUP BY Year,Region
ORDER BY Year;

-- Query 27 : Models with sales greater than 20000
SELECT Model,
SUM(`Sales Volume`) AS Total_Sales
FROM lamborghini_sales
GROUP BY Model
HAVING Total_Sales > 20000;

-- =========================
-- BUSINESS ANALYSIS
-- =========================

-- Query 28 : Total revenue by model
SELECT Model,
SUM(`Base Price (USD)` * `Sales Volume`) AS Total_Revenue
FROM lamborghini_sales
GROUP BY Model
ORDER BY Total_Revenue DESC;

-- Query 29 : Top 3 selling models
SELECT Model,
SUM(`Sales Volume`) AS Total_Sales
FROM lamborghini_sales
GROUP BY Model
ORDER BY Total_Sales DESC
LIMIT 3;

-- =========================
-- SUBQUERY
-- =========================

-- Query 30 : Cars priced above average
SELECT *
FROM lamborghini_sales
WHERE `Base Price (USD)` >
(
SELECT AVG(`Base Price (USD)`)
FROM lamborghini_sales
);

-- =========================
-- ADVANCED BUSINESS INSIGHTS
-- =========================

-- Query 31 : Total revenue by region
SELECT
    Region,
    SUM(`Base Price (USD)` * `Sales Volume`) AS Total_Revenue
FROM lamborghini_sales
GROUP BY Region
ORDER BY Total_Revenue DESC;

-- Query 32 : Total revenue by year
SELECT
    Year,
    SUM(`Base Price (USD)` * `Sales Volume`) AS Total_Revenue
FROM lamborghini_sales
GROUP BY Year
ORDER BY Year;

-- Query 33 : Average sales volume by region
SELECT
    Region,
    AVG(`Sales Volume`) AS Average_Sales
FROM lamborghini_sales
GROUP BY Region
ORDER BY Average_Sales DESC;

-- Query 34 : Average selling price by model
SELECT
    Model,
    AVG(`Base Price (USD)`) AS Average_Price
FROM lamborghini_sales
GROUP BY Model
ORDER BY Average_Price DESC;

-- Query 35 : Highest revenue generating year
SELECT
    Year,
    SUM(`Base Price (USD)` * `Sales Volume`) AS Revenue
FROM lamborghini_sales
GROUP BY Year
ORDER BY Revenue DESC
LIMIT 1;

-- =========================
-- MARKET SHARE ANALYSIS
-- =========================

-- Query 36 : Market share by region (%)
SELECT
    Region,
    ROUND(
        SUM(`Sales Volume`) * 100 /
        (SELECT SUM(`Sales Volume`) FROM lamborghini_sales),
        2
    ) AS Market_Share_Percentage
FROM lamborghini_sales
GROUP BY Region
ORDER BY Market_Share_Percentage DESC;

-- Query 37 : Market share by model (%)
SELECT
    Model,
    ROUND(
        SUM(`Sales Volume`) * 100 /
        (SELECT SUM(`Sales Volume`) FROM lamborghini_sales),
        2
    ) AS Market_Share_Percentage
FROM lamborghini_sales
GROUP BY Model
ORDER BY Market_Share_Percentage DESC;

-- =========================
-- PRODUCT PERFORMANCE
-- =========================

-- Query 38 : Most popular color based on sales
SELECT
    Color,
    SUM(`Sales Volume`) AS Total_Sales
FROM lamborghini_sales
GROUP BY Color
ORDER BY Total_Sales DESC;

-- Query 39 : Average horsepower by model
SELECT
    Model,
    AVG(Horsepower) AS Average_Horsepower
FROM lamborghini_sales
GROUP BY Model
ORDER BY Average_Horsepower DESC;

-- Query 40 : Highest selling model in each region
SELECT
    Region,
    Model,
    SUM(`Sales Volume`) AS Total_Sales
FROM lamborghini_sales
GROUP BY Region, Model
ORDER BY Region, Total_Sales DESC;

-- =========================
-- PRICE SEGMENT ANALYSIS
-- =========================

-- Query 41 : Cars priced above $500000
SELECT *
FROM lamborghini_sales
WHERE `Base Price (USD)` > 500000;

-- Query 42 : Average price by year
SELECT
    Year,
    AVG(`Base Price (USD)`) AS Average_Price
FROM lamborghini_sales
GROUP BY Year
ORDER BY Year;

-- Query 43 : Total sales of premium cars (Price > 500000)
SELECT
    SUM(`Sales Volume`) AS Premium_Car_Sales
FROM lamborghini_sales
WHERE `Base Price (USD)` > 500000;

-- =========================
-- YEARLY PERFORMANCE
-- =========================

-- Query 44 : Best selling year
SELECT
    Year,
    SUM(`Sales Volume`) AS Total_Sales
FROM lamborghini_sales
GROUP BY Year
ORDER BY Total_Sales DESC
LIMIT 1;

-- Query 45 : Lowest selling year
SELECT
    Year,
    SUM(`Sales Volume`) AS Total_Sales
FROM lamborghini_sales
GROUP BY Year
ORDER BY Total_Sales ASC
LIMIT 1;

-- =========================
-- SUBQUERY ANALYSIS
-- =========================

-- Query 46 : Models whose total sales are above average model sales
SELECT
    Model,
    SUM(`Sales Volume`) AS Total_Sales
FROM lamborghini_sales
GROUP BY Model
HAVING SUM(`Sales Volume`) >
(
    SELECT AVG(ModelSales)
    FROM
    (
        SELECT SUM(`Sales Volume`) AS ModelSales
        FROM lamborghini_sales
        GROUP BY Model
    ) AS AvgSales
);

-- Query 47 : Cars with horsepower above average
SELECT *
FROM lamborghini_sales
WHERE Horsepower >
(
    SELECT AVG(Horsepower)
    FROM lamborghini_sales
);

-- Query 48 : Cars having the maximum sales volume
SELECT *
FROM lamborghini_sales
WHERE `Sales Volume` =
(
    SELECT MAX(`Sales Volume`)
    FROM lamborghini_sales
);

-- =========================
-- EXECUTIVE SUMMARY
-- =========================

-- Query 49 : Overall business summary
SELECT
    COUNT(*) AS Total_Records,
    SUM(`Sales Volume`) AS Total_Sales,
    ROUND(AVG(`Sales Volume`),2) AS Average_Sales,
    ROUND(AVG(`Base Price (USD)`),2) AS Average_Price,
    MAX(`Base Price (USD)`) AS Highest_Price,
    MIN(`Base Price (USD)`) AS Lowest_Price,
    ROUND(AVG(Horsepower),2) AS Average_Horsepower
FROM lamborghini_sales;

-- Query 50 : Complete revenue generated by all Lamborghini sales
SELECT
    SUM(`Base Price (USD)` * `Sales Volume`) AS Total_Revenue
FROM lamborghini_sales;

-- ==========================================================
-- End of Lamborghini Sales SQL Analysis
-- Total Queries : 50
-- Author : Paluru Sujana
-- ==========================================================