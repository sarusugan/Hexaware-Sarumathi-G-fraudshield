
USE RetailSalesDB;

-- QUERY 1: TOP 5 PRODUCTS BY REVENUE
SELECT
    P.ProductID,
    P.ProductName,
    ROUND(SUM(OI.Quantity * OI.UnitPrice), 2) AS Revenue
FROM Products P
JOIN Order_Items OI ON P.ProductID = OI.ProductID
GROUP BY P.ProductID, P.ProductName
ORDER BY Revenue DESC
LIMIT 5;


-- QUERY 2: MONTH-WISE SALES
SELECT
    DATE_FORMAT(O.OrderDate, '%Y-%m') AS SalesMonth,
    ROUND(SUM(OI.Quantity * OI.UnitPrice), 2) AS MonthlySales
FROM Orders O
JOIN Order_Items OI ON O.OrderID = OI.OrderID
GROUP BY DATE_FORMAT(O.OrderDate, '%Y-%m')
ORDER BY SalesMonth;


-- QUERY 3: CUSTOMERS WITH MORE THAN 3 ORDERS
SELECT
    C.CustomerID,
    C.CustomerName,
    COUNT(O.OrderID) AS TotalOrders
FROM Customers C
JOIN Orders O ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.CustomerName
HAVING COUNT(O.OrderID) > 3;


-- QUERY 4: AVERAGE BASKET VALUE PER CITY
SELECT
    C.City,
    ROUND(AVG(OrderTotals.OrderValue), 2) AS AverageBasketValue
FROM Customers C
JOIN (
    SELECT
        O.OrderID,
        O.CustomerID,
        SUM(OI.Quantity * OI.UnitPrice) AS OrderValue
    FROM Orders O
    JOIN Order_Items OI ON O.OrderID = OI.OrderID
    GROUP BY O.OrderID, O.CustomerID
) AS OrderTotals
ON C.CustomerID = OrderTotals.CustomerID
GROUP BY C.City;


-- QUERY 5: ORDERS WITHOUT PAYMENT (LEFT JOIN)
SELECT
    O.OrderID,
    O.OrderDate,
    P.PaymentStatus
FROM Orders O
LEFT JOIN Payments P ON O.OrderID = P.OrderID
WHERE P.PaymentID IS NULL;


-- QUERY 6: CUSTOMERS WITH NO ORDERS
SELECT
    C.CustomerID,
    C.CustomerName,
    C.City
FROM Customers C
LEFT JOIN Orders O ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;


-- QUERY 7: PRODUCT CATEGORY REVENUE SHARE
SELECT
    P.Category,
    ROUND(SUM(OI.Quantity * OI.UnitPrice), 2) AS CategoryRevenue,
    ROUND(
        SUM(OI.Quantity * OI.UnitPrice) * 100 /
        (SELECT SUM(Quantity * UnitPrice) FROM Order_Items),
        2
    ) AS RevenueSharePercentage
FROM Products P
JOIN Order_Items OI ON P.ProductID = OI.ProductID
GROUP BY P.Category
ORDER BY CategoryRevenue DESC;


-- QUERY 8: DAY WITH HIGHEST SALES
SELECT
    O.OrderDate,
    ROUND(SUM(OI.Quantity * OI.UnitPrice), 2) AS DailySales
FROM Orders O
JOIN Order_Items OI ON O.OrderID = OI.OrderID
GROUP BY O.OrderDate
ORDER BY DailySales DESC
LIMIT 1;


-- ADDITIONAL FUNCTION EXAMPLES
SELECT
    UPPER(C.CustomerName) AS CustomerNameUpper,
    CONCAT(C.CustomerName, ' - ', C.City) AS CustomerDetails,
    DATEDIFF(CURDATE(), O.OrderDate) AS DaysSinceOrder,
    FORMAT(OI.Quantity * OI.UnitPrice, 2) AS FormattedAmount,
    ROUND(OI.Quantity * OI.UnitPrice, 2) AS RoundedAmount
FROM Customers C
JOIN Orders O ON C.CustomerID = O.CustomerID
JOIN Order_Items OI ON O.OrderID = OI.OrderID
LIMIT 10;


-- NULL BEHAVIOUR
SELECT
    COUNT(*) AS TotalPaymentRows,
    COUNT(Amount) AS NonNullPaymentAmounts,
    AVG(Amount) AS AveragePaymentAmount
FROM Payments;

-- Demonstrate NULL behaviour with a LEFT JOIN
SELECT
    COUNT(*) AS TotalOrders,
    COUNT(P.PaymentID) AS OrdersWithPayment,
    COUNT(*) - COUNT(P.PaymentID) AS OrdersWithoutPayment
FROM Orders O
LEFT JOIN Payments P ON O.OrderID = P.OrderID;
