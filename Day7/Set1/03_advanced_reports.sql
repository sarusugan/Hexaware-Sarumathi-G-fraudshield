-- DAY 7 - SET 1: LOGISTICS SHIPMENT ANALYSIS
-- SQL Server 2025 / T-SQL
USE LogisticsDB;
GO

-- Q1. Shipments delayed by more than two days, with carrier names.
SELECT s.ShipmentID, s.TrackingNumber, c.CarrierName,
       s.ExpectedDeliveryDate, s.ActualDeliveryDate,
       DATEDIFF(DAY,s.ExpectedDeliveryDate,s.ActualDeliveryDate) AS DelayDays
FROM dbo.Shipments AS s
JOIN dbo.Carriers AS c ON c.CarrierID=s.CarrierID
WHERE s.ActualDeliveryDate IS NOT NULL
  AND DATEDIFF(DAY,s.ExpectedDeliveryDate,s.ActualDeliveryDate)>2
ORDER BY DelayDays DESC, s.ShipmentID;
GO

-- Q2. Hubs with no outbound shipments (LEFT JOIN).
SELECT h.HubID,h.HubName,h.City
FROM dbo.Hubs AS h
LEFT JOIN dbo.Shipments AS s ON s.OriginHubID=h.HubID
WHERE s.ShipmentID IS NULL;
GO

-- Q3. Employees and their supervisors (SELF JOIN).
SELECT e.EmployeeID,e.EmployeeName,e.JobTitle,
       m.EmployeeName AS SupervisorName
FROM dbo.Employees AS e
LEFT JOIN dbo.Employees AS m ON e.ManagerID=m.EmployeeID
ORDER BY e.EmployeeID;
GO

-- Q4. Shipment manifest: customer, carrier, origin and destination (multiple INNER JOINs).
SELECT s.ShipmentID,s.TrackingNumber,cu.CustomerName,ca.CarrierName,
       oh.HubName AS OriginHub,dh.HubName AS DestinationHub,
       s.ShippingCost,s.ShipmentStatus
FROM dbo.Shipments AS s
JOIN dbo.Customers AS cu ON cu.CustomerID=s.CustomerID
JOIN dbo.Carriers AS ca ON ca.CarrierID=s.CarrierID
JOIN dbo.Hubs AS oh ON oh.HubID=s.OriginHubID
JOIN dbo.Hubs AS dh ON dh.HubID=s.DestinationHubID
ORDER BY s.ShipmentID;
GO

-- Q5. Carriers whose average delivery delay is above the overall average delay.
-- Correlated comparison is expressed using a scalar subquery for overall average.
WITH CarrierDelay AS (
    SELECT c.CarrierID,c.CarrierName,
           AVG(CAST(DATEDIFF(DAY,s.ExpectedDeliveryDate,s.ActualDeliveryDate) AS DECIMAL(10,2))) AS AvgDelayDays
    FROM dbo.Carriers AS c
    JOIN dbo.Shipments AS s ON s.CarrierID=c.CarrierID
    WHERE s.ActualDeliveryDate IS NOT NULL
    GROUP BY c.CarrierID,c.CarrierName
)
SELECT CarrierName,AvgDelayDays
FROM CarrierDelay
WHERE AvgDelayDays > (
    SELECT AVG(CAST(DATEDIFF(DAY,ExpectedDeliveryDate,ActualDeliveryDate) AS DECIMAL(10,2)))
    FROM dbo.Shipments
    WHERE ActualDeliveryDate IS NOT NULL
)
ORDER BY AvgDelayDays DESC;
GO

-- Q6. Customers who have shipped to EVERY hub (NOT EXISTS / relational division).
SELECT cu.CustomerID,cu.CustomerName
FROM dbo.Customers AS cu
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.Hubs AS h
    WHERE NOT EXISTS (
        SELECT 1
        FROM dbo.Shipments AS s
        WHERE s.CustomerID=cu.CustomerID
          AND s.DestinationHubID=h.HubID
    )
);
GO

-- Q7. Shipments whose shipping cost is greater than the average cost for their origin hub (correlated subquery).
SELECT s.ShipmentID,s.TrackingNumber,s.OriginHubID,s.ShippingCost
FROM dbo.Shipments AS s
WHERE s.ShippingCost > (
    SELECT AVG(s2.ShippingCost)
    FROM dbo.Shipments AS s2
    WHERE s2.OriginHubID=s.OriginHubID
)
ORDER BY s.OriginHubID,s.ShippingCost DESC;
GO

-- Q8. Customers who have at least one shipment handled by SwiftLine Logistics (IN subquery).
SELECT CustomerID,CustomerName
FROM dbo.Customers
WHERE CustomerID IN (
    SELECT s.CustomerID
    FROM dbo.Shipments AS s
    JOIN dbo.Carriers AS c ON c.CarrierID=s.CarrierID
    WHERE c.CarrierName='SwiftLine Logistics'
);
GO

-- Q9. Shipments whose cost is greater than ANY shipment cost handled by MetroCargo.
SELECT ShipmentID,TrackingNumber,ShippingCost
FROM dbo.Shipments
WHERE ShippingCost > ANY (
    SELECT s.ShippingCost
    FROM dbo.Shipments AS s
    JOIN dbo.Carriers AS c ON c.CarrierID=s.CarrierID
    WHERE c.CarrierName='MetroCargo'
)
ORDER BY ShippingCost DESC;
GO

-- Q10. Shipments whose cost is greater than ALL shipment costs handled by MetroCargo.
SELECT ShipmentID,TrackingNumber,ShippingCost
FROM dbo.Shipments
WHERE ShippingCost > ALL (
    SELECT s.ShippingCost
    FROM dbo.Shipments AS s
    JOIN dbo.Carriers AS c ON c.CarrierID=s.CarrierID
    WHERE c.CarrierName='MetroCargo'
)
ORDER BY ShippingCost DESC;
GO

-- Nested subquery: second-highest distinct shipping cost per origin hub.
SELECT h.HubName,x.SecondHighestShippingCost
FROM dbo.Hubs AS h
CROSS APPLY (
    SELECT MAX(costs.ShippingCost) AS SecondHighestShippingCost
    FROM (
        SELECT DISTINCT TOP (2) s.ShippingCost
        FROM dbo.Shipments AS s
        WHERE s.OriginHubID=h.HubID
        ORDER BY s.ShippingCost DESC
    ) AS costs
    WHERE costs.ShippingCost < (
        SELECT MAX(s2.ShippingCost)
        FROM dbo.Shipments AS s2
        WHERE s2.OriginHubID=h.HubID
    )
) AS x
WHERE x.SecondHighestShippingCost IS NOT NULL
ORDER BY h.HubID;
GO

-- Rewrite example 1: IN subquery from Q8 rewritten as JOIN.
SELECT DISTINCT cu.CustomerID,cu.CustomerName
FROM dbo.Customers AS cu
JOIN dbo.Shipments AS s ON s.CustomerID=cu.CustomerID
JOIN dbo.Carriers AS c ON c.CarrierID=s.CarrierID
WHERE c.CarrierName='SwiftLine Logistics';
GO

-- Rewrite example 2: NOT EXISTS no-outbound-hub query rewritten as LEFT JOIN.
SELECT h.HubID,h.HubName,h.City
FROM dbo.Hubs AS h
LEFT JOIN dbo.Shipments AS s ON s.OriginHubID=h.HubID
WHERE s.ShipmentID IS NULL;
GO


-- Additional JOIN demonstration: FULL OUTER JOIN shipment/event reconciliation.
-- Preserves unmatched rows from either side; the current FK-constrained sample
-- has matching events for every shipment.
SELECT s.ShipmentID,s.TrackingNumber,e.EventID,e.EventType,e.EventDateTime
FROM dbo.Shipments AS s
FULL OUTER JOIN dbo.DeliveryEvents AS e ON e.ShipmentID=s.ShipmentID
ORDER BY COALESCE(s.ShipmentID,e.ShipmentID),e.EventDateTime;
GO
