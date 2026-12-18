CREATE DATABASE retail_sales;
USE retail_sales;

-- SHOW ROWS
SELECT COUNT(*) AS Total_Rows
FROM retail_update;

-- SHOW VAR
SHOW VARIABLES LIKE 'secure_file_priv';

-- LOAD DATA
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/retail_update.csv'
INTO TABLE retail_update
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

TRUNCATE TABLE retail_update;

-- FIRST 10 RECORDS check 
SELECT * FROM retail_update
LIMIT 10;

-- COLUMN COUNT CHECK
SELECT COUNT(*) AS Total_Columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'retail_sales'
AND TABLE_NAME = 'retail_update';

-- CATEGORIES WISE CHECK
SELECT Category, SUM(Sales) AS Total_Sales
FROM retail_update
GROUP BY Category;

-- OVERALL COMPANY PROFIT & SALES
SELECT SUM(Sales) AS Total_Sales, SUM(Profit) AS Total_Profit
FROM retail_update;

-- HIGHEST SALES & PROFIT
SELECT Category,SUM(Sales) AS Total_Sales, SUM(Profit) AS Total_Profit
FROM retail_update
GROUP BY Category
ORDER BY Total_Sales DESC;

-- REGION GENERATED HIGHEST SALES & PROFIT
SELECT Region,SUM(Sales) AS Total_Sales,SUM(Profit) AS Total_Profit
FROM retail_update
GROUP BY Region
ORDER BY Total_Sales DESC;

-- CUSTOMERS SEGMENT SALES & PROFIT
SELECT Segment,SUM(Sales) AS Total_Sales,SUM(Profit) AS Total_Profit
FROM retail_update
GROUP BY Segment
ORDER BY Total_Sales DESC;

-- SUB CATEGORIES-WISE SALES & PROFIT
SELECT `Sub-Category`, SUM(Sales), SUM(Profit)
FROM retail_update
GROUP BY `Sub-Category`;

-- SHIP MODE ANALYSIS
SELECT `Ship_Mode`, SUM(Sales), SUM(Profit)
FROM retail_update
GROUP BY `Ship_Mode`;

-- YEAR-WISE SALES ANALYSIS
SELECT YEAR(STR_TO_DATE(`Order_Date`, '%m-%d-%Y')) AS Year,
SUM(Sales) AS Total_Sales
FROM retail_update
GROUP BY Year
ORDER BY Year;

-- MONTHLY SALES_ANALYSIS
SELECT MONTH(STR_TO_DATE(`Order_Date`, '%m-%d-%Y')) AS Month,
SUM(Sales) AS Total_Sales
FROM retail_update
GROUP BY Month
ORDER BY Month;

-- TOP 10 CUSTOMER ANALYSIS
SELECT Customer_Name, SUM(Sales) AS Total_Sales
FROM retail_update
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 10;

-- TOP 10 PRODUCTS
SELECT Product_Name, SUM(Sales) AS Total_Sales
FROM retail_update
GROUP BY Product_Name
ORDER BY Total_Sales DESC
LIMIT 10;

-- TOP 10 PROFITABLE PRODUCTS
SELECT Product_Name, SUM(Profit) AS Total_Profit
FROM retail_update
GROUP BY Product_Name
ORDER BY Total_Profit DESC
LIMIT 10;

-- LOSS MAKING PRODUCTS
SELECT Product_Name, SUM(Profit) AS Total_Profit
FROM retail_update
GROUP BY Product_Name
HAVING SUM(Profit) < 0
ORDER BY Total_Profit;

-- STATE-WISE SALES
SELECT State, SUM(Sales) AS Total_Sales
FROM retail_update
GROUP BY State
ORDER BY Total_Sales DESC;

-- DISCOUNT
SELECT Discount, SUM(Sales) AS Total_Sales,
SUM(Profit) AS Total_Profit
FROM retail_update
GROUP BY Discount
ORDER BY Discount;




DESCRIBE retail_update;