CREATE DATABASE IF NOT EXISTS smart_food_price_dw;
USE smart_food_price_dw;

SHOW TABLES;

SELECT 'Dim_Date' AS Table_Name,
COUNT(*) AS Total_Records
FROM Dim_Date

UNION ALL

SELECT 'Dim_Product', COUNT(*)
FROM Dim_Product

UNION ALL

SELECT 'Dim_Geography', COUNT(*)
FROM Dim_Geography

UNION ALL

SELECT 'Dim_Market', COUNT(*)
FROM Dim_Market

UNION ALL

SELECT 'Fact_Food_Prices', COUNT(*)
FROM Fact_Food_Prices;

USE smart_food_price_dw;

SELECT *
FROM Dim_Product;

SELECT *
FROM Dim_Geography
ORDER BY Division, District;

SELECT
    MIN(Full_Date) AS Starting_Date,
    MAX(Full_Date) AS Ending_Date,
    COUNT(*) AS Total_Dates
FROM Dim_Date;

SELECT *
FROM Fact_Food_Prices
LIMIT 10;

SELECT
    d.Year,
    p.Product_Name,
    ROUND(AVG(f.Price_Value), 2) AS Average_Price

FROM Fact_Food_Prices f

JOIN Dim_Date d
    ON f.Date_ID = d.Date_ID

JOIN Dim_Product p
    ON f.Product_ID = p.Product_ID

GROUP BY
    d.Year,
    p.Product_Name

ORDER BY
    d.Year,
    p.Product_Name;

    SELECT
    d.Year,
    d.Quarter,
    d.Month,
    d.Month_Name,
    p.Product_Name,

    ROUND(AVG(f.Price_Value), 2) AS Average_Price

FROM Fact_Food_Prices f

JOIN Dim_Date d
    ON f.Date_ID = d.Date_ID

JOIN Dim_Product p
    ON f.Product_ID = p.Product_ID

GROUP BY
    d.Year,
    d.Quarter,
    d.Month,
    d.Month_Name,
    p.Product_Name

ORDER BY
    d.Year,
    d.Quarter,
    d.Month,
    p.Product_Name;

    SELECT
    d.Year,
    g.Division,
    g.District,
    m.Market_Name,
    p.Product_Name,

    ROUND(AVG(f.Price_Value), 2) AS Average_Price

FROM Fact_Food_Prices f

JOIN Dim_Date d
    ON f.Date_ID = d.Date_ID

JOIN Dim_Product p
    ON f.Product_ID = p.Product_ID

JOIN Dim_Market m
    ON f.Market_ID = m.Market_ID

JOIN Dim_Geography g
    ON f.Geography_ID = g.Geography_ID

WHERE
    p.Product_Name = 'Rice'

GROUP BY
    d.Year,
    g.Division,
    g.District,
    m.Market_Name,
    p.Product_Name

ORDER BY
    d.Year,
    g.Division,
    g.District;

    SELECT
    d.Year,
    g.Division,
    p.Product_Name,

    ROUND(AVG(f.Price_Value), 2) AS Average_Price

FROM Fact_Food_Prices f

JOIN Dim_Date d
    ON f.Date_ID = d.Date_ID

JOIN Dim_Product p
    ON f.Product_ID = p.Product_ID

JOIN Dim_Geography g
    ON f.Geography_ID = g.Geography_ID

WHERE
    p.Product_Name IN ('Rice', 'Lentils')

    AND d.Year BETWEEN 2020 AND 2025

    AND g.Division IN ('Dhaka', 'Chattogram')

GROUP BY
    d.Year,
    g.Division,
    p.Product_Name

ORDER BY
    d.Year,
    g.Division,
    p.Product_Name;

    SELECT
    Date_ID,
    Product_ID,
    Market_ID,
    Geography_ID,
    COUNT(*) AS Duplicate_Count

FROM Fact_Food_Prices

GROUP BY
    Date_ID,
    Product_ID,
    Market_ID,
    Geography_ID

HAVING COUNT(*) > 1;

SELECT COUNT(*) AS Missing_Prices
FROM Fact_Food_Prices
WHERE Price_Value IS NULL;

SELECT
    p.Product_Name,
    COUNT(*) AS Total_Records,

    ROUND(AVG(f.Price_Value), 2) AS Average_Price

FROM Fact_Food_Prices f

JOIN Dim_Product p
    ON f.Product_ID = p.Product_ID

GROUP BY
    p.Product_Name

ORDER BY
    Average_Price DESC;