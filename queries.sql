-- Superstore Sales Analytics SQL Queries

-- 1. Overall Sales, Profit, and Profit Margin
SELECT
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    SUM(Profit)/SUM(Sales)*100 AS OverallProfitMargin
FROM superstore;

-- 2. Category-wise Sales, Profit, and Profit Margin
SELECT
    Category,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    SUM(Profit)/SUM(Sales)*100 AS ProfitMargin
FROM superstore
GROUP BY Category
ORDER BY TotalSales DESC;

-- 3. Monthly Sales & Profit Trend
SELECT
    DATE_TRUNC('month', Order_Date) AS Month,
    SUM(Sales) AS MonthlySales,
    SUM(Profit) AS MonthlyProfit
FROM superstore
GROUP BY Month
ORDER BY Month;

-- 4. Region-wise Sales, Profit, and Profit Margin
SELECT
    Region,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    SUM(Profit)/SUM(Sales)*100 AS ProfitMargin
FROM superstore
GROUP BY Region
ORDER BY TotalSales DESC;

-- 5. Top 10 Products by Sales
SELECT
    Product_Name,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit
FROM superstore
GROUP BY Product_Name
ORDER BY TotalSales DESC
LIMIT 10;

-- 6. Bottom 10 Products by Profit (Unprofitable Products)
SELECT
    Product_Name,
    SUM(Profit) AS TotalProfit
FROM superstore
GROUP BY Product_Name
HAVING SUM(Profit) < 0
ORDER BY TotalProfit ASC
LIMIT 10;
