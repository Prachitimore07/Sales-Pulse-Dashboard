-- =====================================================
-- Sales Pulse Dashboard Project
-- Database: sales_pulse_db
-- Description: SQL queries used for Power BI dashboard
-- =====================================================

-- Create the database (Run only once)
CREATE DATABASE sales_pulse_db;

-- Select the database
USE sales_pulse_db;

-- Check the currently selected database
SELECT DATABASE();

-- =====================================================
-- 1. Display the first 10 records of the sales dataset
-- =====================================================
SELECT *
FROM sales_data_sample
LIMIT 10;

-- =====================================================
-- 2. Display the table structure (column names & data types)
-- =====================================================
DESCRIBE sales_data_sample;

-- =====================================================
-- 3. Calculate Total Sales
-- Used for KPI Card in Power BI
-- =====================================================
SELECT
    SUM(SALES) AS Total_Sales
FROM sales_data_sample;

-- =====================================================
-- 4. Count Total Unique Orders
-- Used for KPI Card in Power BI
-- =====================================================
SELECT
    COUNT(DISTINCT ORDERNUMBER) AS Total_Orders
FROM sales_data_sample;

-- =====================================================
-- 5. Sales by Country
-- Used for Country Analysis
-- =====================================================
SELECT
    COUNTRY,
    SUM(SALES) AS Total_Sales
FROM sales_data_sample
GROUP BY COUNTRY
ORDER BY Total_Sales DESC;

-- =====================================================
-- 6. Top 10 Customers by Sales
-- Used for Top Customers Bar Chart
-- =====================================================
SELECT
    CUSTOMERNAME,
    SUM(SALES) AS Total_Sales
FROM sales_data_sample
GROUP BY CUSTOMERNAME
ORDER BY Total_Sales DESC
LIMIT 10;

-- =====================================================
-- 7. Sales by Product Line
-- Used for Donut Chart
-- =====================================================
SELECT
    PRODUCTLINE,
    SUM(SALES) AS Total_Sales
FROM sales_data_sample
GROUP BY PRODUCTLINE
ORDER BY Total_Sales DESC;

-- =====================================================
-- 8. Monthly Sales Trend
-- Used for Line Chart
-- =====================================================
SELECT
    MONTH_ID,
    SUM(SALES) AS Total_Sales
FROM sales_data_sample
GROUP BY MONTH_ID
ORDER BY MONTH_ID;

-- =====================================================
-- 9. Yearly Sales Performance
-- Used for Year Filter Analysis
-- =====================================================
SELECT
    YEAR_ID,
    SUM(SALES) AS Total_Sales
FROM sales_data_sample
GROUP BY YEAR_ID;

-- =====================================================
-- 10. Top 10 Cities by Sales
-- Used for Top Cities Bar Chart
-- =====================================================
SELECT
    CITY,
    SUM(SALES) AS Total_Sales
FROM sales_data_sample
GROUP BY CITY
ORDER BY Total_Sales DESC
LIMIT 10;

-- =====================================================
-- 11. Calculate Average Order Value
-- Used for KPI Card
-- =====================================================
SELECT
    AVG(SALES) AS Average_Order_Value
FROM sales_data_sample;

-- =====================================================
-- 12. Display All Tables in the Database
-- =====================================================
USE sales_pulse_db;

SHOW TABLES;

-- =====================================================
-- 13. Preview the First 5 Records
-- =====================================================
SELECT *
FROM sales_data_sample
LIMIT 5;

-- =====================================================
-- 14. Display All Databases Available in MySQL
-- =====================================================
SHOW DATABASES;