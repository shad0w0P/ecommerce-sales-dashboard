-- ============================================================
-- E-commerce Sales & Customer Insights Dashboard
-- SQL Queries | Author: Atul Pandey
-- ============================================================

-- ── 1. Total Sales & Profit ───────────────────────────────────
SELECT
    ROUND(SUM(Sales), 2)  AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders;


-- ── 2. Total Sales by Category ───────────────────────────────
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM orders
GROUP BY Category
ORDER BY Total_Sales DESC;


-- ── 3. Top 10 Customers by Sales ─────────────────────────────
SELECT
    Customer_Name,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM orders
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 10;


-- ── 4. Monthly Sales Trend ────────────────────────────────────
SELECT
    YEAR(Order_Date)  AS Year,
    MONTH(Order_Date) AS Month,
    ROUND(SUM(Sales), 2) AS Monthly_Sales
FROM orders
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Year, Month;


-- ── 5. Region-wise Sales & Profit ────────────────────────────
SELECT
    Region,
    ROUND(SUM(Sales), 2)  AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders
GROUP BY Region
ORDER BY Total_Sales DESC;


-- ── 6. Top 10 Products by Sales ──────────────────────────────
SELECT
    Product_Name,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM orders
GROUP BY Product_Name
ORDER BY Total_Sales DESC
LIMIT 10;


-- ── 7. Sub-Category Performance ──────────────────────────────
SELECT
    Sub_Category,
    ROUND(SUM(Sales), 2)  AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders
GROUP BY Sub_Category
ORDER BY Total_Sales DESC;


-- ── 8. Yearly Sales Growth ────────────────────────────────────
SELECT
    YEAR(Order_Date) AS Year,
    ROUND(SUM(Sales), 2) AS Yearly_Sales
FROM orders
GROUP BY YEAR(Order_Date)
ORDER BY Year;


-- ── 9. Orders with Negative Profit (Loss) ────────────────────
SELECT
    Order_ID,
    Customer_Name,
    Product_Name,
    ROUND(Sales, 2)  AS Sales,
    ROUND(Profit, 2) AS Profit
FROM orders
WHERE Profit < 0
ORDER BY Profit ASC
LIMIT 20;


-- ── 10. Segment-wise Sales ────────────────────────────────────
SELECT
    Segment,
    ROUND(SUM(Sales), 2)  AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders
GROUP BY Segment
ORDER BY Total_Sales DESC;
