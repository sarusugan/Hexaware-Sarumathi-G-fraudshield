-- DAY 6 - SET 1
-- SQL FUNCTIONS AND NULL DEMONSTRATION

USE RetailSalesDB;
GO

-- TASK 2: STRING, DATE AND MATHEMATICAL FUNCTIONS

DECLARE @ReportDate DATE = '2026-12-20';

SELECT TOP (10)

    -- UPPER FUNCTION
    UPPER(C.CustomerName) AS CustomerNameUpper,

    -- CONCAT FUNCTION
    CONCAT(C.CustomerName, ' - ', C.City)
        AS CustomerDetails,

    -- DATEDIFF FUNCTION
    DATEDIFF(DAY, O.OrderDate, @ReportDate)
        AS DaysSinceOrder,

    -- FORMAT FUNCTION
    FORMAT(
        OI.Quantity * OI.UnitPrice,
        'N2'
    ) AS FormattedAmount,

    -- ROUND FUNCTION
    ROUND(
        OI.Quantity * OI.UnitPrice,
        2
    ) AS RoundedAmount

FROM dbo.Customers AS C
INNER JOIN dbo.Orders AS O
    ON C.CustomerID = O.CustomerID
INNER JOIN dbo.Order_Items AS OI
    ON O.OrderID = OI.OrderID
ORDER BY
    O.OrderID;
GO


-- TASK 3: NULL BEHAVIOUR
-- COUNT(*) counts every row.
-- COUNT(Amount) ignores NULL values.
-- AVG(Amount) ignores NULL values.

SELECT
    COUNT(*) AS TotalPaymentRows,

    COUNT(Amount) AS NonNullPaymentAmounts,

    AVG(Amount) AS AveragePaymentAmount

FROM dbo.Payments;
GO


-- NULL DEMONSTRATION USING LEFT JOIN
-- All 14 orders are included.
-- Orders without payments have NULL payment columns.

SELECT
    COUNT(*) AS TotalOrders,

    COUNT(P.PaymentID) AS OrdersWithPayment,

    COUNT(P.Amount) AS OrdersWithNonNullAmount,

    COUNT(*) - COUNT(P.PaymentID)
        AS OrdersWithoutPayment,

    AVG(P.Amount) AS AveragePaymentAmount

FROM dbo.Orders AS O
LEFT JOIN dbo.Payments AS P
    ON O.OrderID = P.OrderID;
GO


-- DISPLAY ORDERS WITH AND WITHOUT PAYMENT

SELECT
    O.OrderID,
    O.OrderDate,
    P.Amount,
    P.PaymentStatus
FROM dbo.Orders AS O
LEFT JOIN dbo.Payments AS P
    ON O.OrderID = P.OrderID
ORDER BY
    O.OrderID;
GO