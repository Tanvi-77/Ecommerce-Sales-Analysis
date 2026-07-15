-- --------------------------------------------------
-- E-Commerce Sales Analysis
-- SQL Analysis
-- --------------------------------------------------


-- DATABASE CREATION --

-- CREATE DATABASE ecommerce_analysis;
-- USE ecommerce_analysis;

-- TABLE CREATION --

-- CREATE TABLE Sales (
--     row_id INT,
--     order_id VARCHAR(30),
--     order_date VARCHAR(20),
--     ship_date VARCHAR(20),
--     ship_mode VARCHAR(30),
--     customer_id VARCHAR(20),
--     customer_name VARCHAR(100),
--     segment VARCHAR(30),
--     country VARCHAR(50),
--     city VARCHAR(50),
--     state VARCHAR(50),
--     postal_code INT,
--     region VARCHAR(30),
--     product_id VARCHAR(30),
--     category VARCHAR(30),
--     sub_category VARCHAR(30),
--     product_name VARCHAR(255),
--     sales DOUBLE,
--     quantity INT,
--     discount DOUBLE,
--     profit DOUBLE
-- );

-- Data imported using MySQL Workbench Import Wizard

-- SQL ANALYSIS QUERIES
-- 1. Total sales
-- SELECT ROUND(SUM(Sales),2) AS Total_Sales
-- FROM Sales;

-- 2. Total Profit
-- SELECT ROUND(SUM(Profit),2) AS Total_Profit
-- FROM Sales;

-- 3. Total Orders
-- SELECT COUNT(DISTINCT Order_ID) AS Total_Orders
-- FROM Sales;

-- 4. Average Sales
-- SELECT ROUND(AVG(Sales),2) AS Average_Sales
-- FROM Sales;

-- 5. Sales by Category
-- SELECT Category,
-- SUM(Sales) AS Total_Sales
-- FROM Sales
-- GROUP BY Category
-- ORDER BY Total_Sales DESC;

-- 6. Profit by Category
-- SELECT Category,
-- SUM(Profit) AS Total_Profit
-- FROM Sales
-- GROUP BY Category
-- ORDER BY Total_Profit DESC;

-- 7. Sales by Region
-- SELECT Region,
-- SUM(Sales) AS Total_Sales
-- FROM Sales
-- GROUP BY Region
-- ORDER BY Total_Sales DESC;

-- 8. 	Profit by Region
-- SELECT Region,
-- SUM(Profit) AS Total_Profit
-- FROM Sales
-- GROUP BY Region
-- ORDER BY Total_Profit DESC;

-- 9. Sales by Segment
-- SELECT Segment,
-- SUM(Sales)
-- FROM Sales
-- GROUP BY Segment;

-- 10. Sales by Ship Mode
-- SELECT Ship_Mode,
-- SUM(Sales)
-- FROM Sales
-- GROUP BY Ship_Mode;

-- 11. Sales by Sub Category
-- SELECT Sub_Category,
-- SUM(Sales)
-- FROM Sales
-- GROUP BY Sub_Category
-- ORDER BY SUM(Sales) DESC;

-- 12. Profit by Sub Category
-- SELECT Sub_Category,
-- SUM(Profit)
-- FROM Sales
-- GROUP BY Sub_Category
-- ORDER BY SUM(Profit) DESC;

-- 13. Top 10 Products
-- SELECT Product_Name,
-- SUM(Sales)
-- FROM Sales
-- GROUP BY Product_Name
-- ORDER BY SUM(Sales) DESC
-- LIMIT 10;

-- 14. Top 10 Customers
-- SELECT Customer_Name,
-- SUM(Sales)
-- FROM Sales
-- GROUP BY Customer_Name
-- ORDER BY SUM(Sales) DESC
-- LIMIT 10;

-- 15. Top 10 Cities
-- SELECT City,
-- SUM(Sales)
-- FROM Sales
-- GROUP BY City
-- ORDER BY SUM(Sales) DESC
-- LIMIT 10;

-- 16. Top 10 States
-- SELECT State,
-- SUM(Sales)
-- FROM Sales
-- GROUP BY State
-- ORDER BY SUM(Sales) DESC
-- LIMIT 10;

-- 17. Monthly Sales Trend
-- SELECT
-- MONTH(Order_Date) AS Month,
-- SUM(Sales)
-- FROM Sales
-- GROUP BY MONTH(Order_Date)
-- ORDER BY Month;

-- 18. Monthly Profit Trend
-- SELECT
-- MONTH(Order_Date) AS Month,
-- SUM(Profit)
-- FROM Sales
-- GROUP BY MONTH(Order_Date)
-- ORDER BY Month;

-- 19. Profit vs Discount
-- SELECT
-- Discount,
-- Profit
-- FROM Sales;

-- 20. Highest Selling Category
-- SELECT Category,
-- SUM(Sales)
-- FROM Sales
-- GROUP BY Category
-- ORDER BY SUM(Sales) DESC
-- LIMIT 1;

-- 21. Highest Profit Region
-- SELECT Region,
-- SUM(Profit)
-- FROM Sales
-- GROUP BY Region
-- ORDER BY SUM(Profit) DESC
-- LIMIT 1;

-- 22. Most Preferred Ship Mode
-- SELECT Ship_Mode,
-- COUNT(*) AS Orders
-- FROM Sales
-- GROUP BY Ship_Mode
-- ORDER BY Orders DESC;



