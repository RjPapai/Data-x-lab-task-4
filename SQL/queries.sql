-- =====================================================
-- SQL DATA ANALYSIS PROJECT
-- Author : RJ Papai
-- Dataset : Sample Superstore
-- Database : SQLite
-- =====================================================

--------------------------------------------------------
-- SHOW TABLES
--------------------------------------------------------
.tables

--------------------------------------------------------
-- SELECT
--------------------------------------------------------
SELECT * FROM orders LIMIT 10;

--------------------------------------------------------
-- WHERE
--------------------------------------------------------
SELECT *
FROM orders
WHERE Sales > 500;

--------------------------------------------------------
-- ORDER BY
--------------------------------------------------------
SELECT *
FROM orders
ORDER BY Profit DESC
LIMIT 10;

--------------------------------------------------------
-- GROUP BY
--------------------------------------------------------
SELECT
    "Customer ID",
    SUM(Sales) AS Total_Sales
FROM orders
GROUP BY "Customer ID"
ORDER BY Total_Sales DESC;

--------------------------------------------------------
-- SUM
--------------------------------------------------------
SELECT
SUM(Sales) AS Total_Sales
FROM orders;

--------------------------------------------------------
-- AVG
--------------------------------------------------------
SELECT
AVG(Profit) AS Average_Profit
FROM orders;

--------------------------------------------------------
-- COUNT
--------------------------------------------------------
SELECT
COUNT(*) AS Total_Orders
FROM orders;

--------------------------------------------------------
-- MAX
--------------------------------------------------------
SELECT
MAX(Sales) AS Highest_Sale
FROM orders;

--------------------------------------------------------
-- MIN
--------------------------------------------------------
SELECT
MIN(Sales) AS Lowest_Sale
FROM orders;

--------------------------------------------------------
-- INNER JOIN
--------------------------------------------------------
SELECT
c."Customer Name",
o."Order ID",
o.Sales,
o.Profit
FROM customers c
INNER JOIN orders o
ON c."Customer ID" = o."Customer ID"
LIMIT 10;

--------------------------------------------------------
-- LEFT JOIN
--------------------------------------------------------
SELECT
c."Customer Name",
o."Order ID",
o.Sales
FROM customers c
LEFT JOIN orders o
ON c."Customer ID" = o."Customer ID"
LIMIT 10;

--------------------------------------------------------
-- RIGHT JOIN ALTERNATIVE (SQLite)
--------------------------------------------------------
SELECT
o."Order ID",
c."Customer Name",
o.Sales
FROM orders o
LEFT JOIN customers c
ON o."Customer ID" = c."Customer ID"
LIMIT 10;

--------------------------------------------------------
-- JOIN PRODUCTS
--------------------------------------------------------
SELECT
p."Product Name",
o.Sales,
o.Profit
FROM products p
INNER JOIN orders o
ON p."Product ID" = o."Product ID"
LIMIT 10;

--------------------------------------------------------
-- CATEGORY WISE SALES
--------------------------------------------------------
SELECT
p.Category,
SUM(o.Sales) AS Total_Sales
FROM products p
INNER JOIN orders o
ON p."Product ID" = o."Product ID"
GROUP BY p.Category
ORDER BY Total_Sales DESC;

--------------------------------------------------------
-- SUBQUERY
--------------------------------------------------------
SELECT *
FROM orders
WHERE Sales >
(
SELECT AVG(Sales)
FROM orders
);

--------------------------------------------------------
-- TOP PROFIT CUSTOMERS
--------------------------------------------------------
SELECT
c."Customer Name",
SUM(o.Profit) AS Total_Profit
FROM customers c
INNER JOIN orders o
ON c."Customer ID" = o."Customer ID"
GROUP BY c."Customer Name"
ORDER BY Total_Profit DESC
LIMIT 10;

--------------------------------------------------------
-- VIEW
--------------------------------------------------------
CREATE VIEW CustomerSales AS
SELECT
c."Customer Name",
SUM(o.Sales) AS Total_Sales,
SUM(o.Profit) AS Total_Profit
FROM customers c
INNER JOIN orders o
ON c."Customer ID" = o."Customer ID"
GROUP BY c."Customer Name";

--------------------------------------------------------
-- DISPLAY VIEW
--------------------------------------------------------
SELECT *
FROM CustomerSales
LIMIT 10;

--------------------------------------------------------
-- INDEX
--------------------------------------------------------
CREATE INDEX idx_customer
ON orders("Customer ID");

--------------------------------------------------------
-- CHECK INDEX
--------------------------------------------------------
.indexes

--------------------------------------------------------
-- CHECK TABLES
--------------------------------------------------------
.tables