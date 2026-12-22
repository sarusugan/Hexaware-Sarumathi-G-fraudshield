-- DAY 6 - SET 1
-- EIGHT RETAIL SALES REPORTS
-- MICROSOFT SQL SERVER 2025

USE RetailSalesDB;
GO

-- QUERY 1: TOP 5 PRODUCTS BY REVENUE

SELECT TOP (5)
    P.ProductID,
    P.ProductName,
    ROUND(SUM(OI.Quantity * OI.UnitPrice), 2) AS Revenue
FROM dbo.Products AS P
INNER JOIN dbo.Order_Items AS OI
    ON P.ProductID = OI.ProductID
GROUP BY
    P.ProductID,
    P.ProductName
ORDER BY
    Revenue DESC,
    P.ProductName;
GO


-- QUERY 2: MONTH-WISE SALES

SELECT
    CONVERT(CHAR(7), O.OrderDate, 126) AS SalesMonth,
    ROUND(SUM(OI.Quantity * OI.UnitPrice), 2) AS MonthlySales
FROM dbo.Orders AS O
INNER JOIN dbo.Order_Items AS OI
    ON O.OrderID = OI.OrderID
GROUP BY
    CONVERT(CHAR(7), O.OrderDate, 126)
ORDER BY
    SalesMonth;
GO


-- QUERY 3: CUSTOMERS WITH MORE THAN 3 ORDERS
-- Demonstrates GROUP BY and HAVING.

SELECT
    C.CustomerID,
    C.CustomerName,
    COUNT(O.OrderID) AS TotalOrders
FROM dbo.Customers AS C
INNER JOIN dbo.Orders AS O
    ON C.CustomerID = O.CustomerID
GROUP BY
    C.CustomerID,
    C.CustomerName
HAVING COUNT(O.OrderID) > 3
ORDER BY
    TotalOrders DESC;
GO


-- QUERY 4: AVERAGE BASKET VALUE PER CITY

SELECT
    C.City,
    ROUND(AVG(OrderTotals.OrderValue), 2)
        AS AverageBasketValue
FROM dbo.Customers AS C
INNER JOIN
(
    SELECT
        O.OrderID,
        O.CustomerID,
        SUM(OI.Quantity * OI.UnitPrice) AS OrderValue
    FROM dbo.Orders AS O
    INNER JOIN dbo.Order_Items AS OI
        ON O.OrderID = OI.OrderID
    GROUP BY
        O.OrderID,
        O.CustomerID
) AS OrderTotals
    ON C.CustomerID = OrderTotals.CustomerID
GROUP BY
    C.City
ORDER BY
    C.City;
GO


-- QUERY 5: ORDERS WITHOUT PAYMENT
-- Demonstrates LEFT JOIN and IS NULL.

SELECT
    O.OrderID,
    O.OrderDate
FROM dbo.Orders AS O
LEFT JOIN dbo.Payments AS P
    ON O.OrderID = P.OrderID
WHERE P.PaymentID IS NULL
ORDER BY
    O.OrderID;
GO


-- QUERY 6: CUSTOMERS WITH NO ORDERS

SELECT
    C.CustomerID,
    C.CustomerName,
    C.City
FROM dbo.Customers AS C
LEFT JOIN dbo.Orders AS O
    ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL
ORDER BY
    C.CustomerID;
GO


-- QUERY 7: PRODUCT CATEGORY REVENUE SHARE

SELECT
    P.Category,

    ROUND(
        SUM(OI.Quantity * OI.UnitPrice),
        2
    ) AS CategoryRevenue,

    ROUND(
        SUM(OI.Quantity * OI.UnitPrice) * 100.0
        / NULLIF(
            (SELECT SUM(Quantity * UnitPrice)
             FROM dbo.Order_Items),
            0
        ),
        2
    ) AS RevenueSharePercentage

FROM dbo.Products AS P
INNER JOIN dbo.Order_Items AS OI
    ON P.ProductID = OI.ProductID
GROUP BY
    P.Category
ORDER BY
    CategoryRevenue DESC;
GO


-- QUERY 8: DAY WITH HIGHEST SALES

SELECT TOP (1)
    O.OrderDate,
    ROUND(
        SUM(OI.Quantity * OI.UnitPrice),
        2
    ) AS DailySales
FROM dbo.Orders AS O
INNER JOIN dbo.Order_Items AS OI
    ON O.OrderID = OI.OrderID
GROUP BY
    O.OrderDate
ORDER BY
    DailySales DESC,
    O.OrderDate;
GO