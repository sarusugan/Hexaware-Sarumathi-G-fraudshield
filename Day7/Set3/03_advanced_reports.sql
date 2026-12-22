-- DAY 7 - SET 3: RETAIL RETURNS AND REFUNDS
-- SQL Server 2025 / T-SQL
USE RetailReturnsDB;
GO

-- Q1. Products with a return rate above 10 percent.
-- Return rate = returned units / sold units.
WITH Sold AS (
    SELECT ProductID,SUM(Quantity) AS UnitsSold
    FROM dbo.Sales GROUP BY ProductID
), Returned AS (
    SELECT s.ProductID,SUM(r.ReturnQuantity) AS UnitsReturned
    FROM dbo.Returns r JOIN dbo.Sales s ON s.SaleID=r.SaleID
    GROUP BY s.ProductID
)
SELECT p.ProductID,p.ProductName,so.UnitsSold,COALESCE(re.UnitsReturned,0) AS UnitsReturned,
       CAST(100.0*COALESCE(re.UnitsReturned,0)/NULLIF(so.UnitsSold,0) AS DECIMAL(6,2)) AS ReturnRatePercent
FROM dbo.Products p
JOIN Sold so ON so.ProductID=p.ProductID
LEFT JOIN Returned re ON re.ProductID=p.ProductID
WHERE 100.0*COALESCE(re.UnitsReturned,0)/NULLIF(so.UnitsSold,0)>10
ORDER BY ReturnRatePercent DESC;
GO

-- Q2. Customers with returns but no refund.
SELECT DISTINCT c.CustomerID,c.CustomerName
FROM dbo.Customers c
JOIN dbo.Sales s ON s.CustomerID=c.CustomerID
JOIN dbo.Returns r ON r.SaleID=s.SaleID
WHERE NOT EXISTS (SELECT 1 FROM dbo.Refunds rf WHERE rf.ReturnID=r.ReturnID);
GO

-- Q3. Stores with the highest total refund value.
WITH StoreRefunds AS (
    SELECT st.StoreID,st.StoreName,st.Region,SUM(rf.RefundAmount) AS TotalRefundValue
    FROM dbo.Stores st
    JOIN dbo.Sales s ON s.StoreID=st.StoreID
    JOIN dbo.Returns r ON r.SaleID=s.SaleID
    JOIN dbo.Refunds rf ON rf.ReturnID=r.ReturnID
    GROUP BY st.StoreID,st.StoreName,st.Region
)
SELECT * FROM StoreRefunds
WHERE TotalRefundValue=(SELECT MAX(TotalRefundValue) FROM StoreRefunds);
GO

-- Q4. Employees and their managers (self join).
SELECT e.EmployeeID,e.EmployeeName,e.JobTitle,st.StoreName,
       m.EmployeeName AS ManagerName
FROM dbo.Employees e
JOIN dbo.Stores st ON st.StoreID=e.StoreID
LEFT JOIN dbo.Employees m ON m.EmployeeID=e.ManagerID
ORDER BY st.StoreName,e.EmployeeID;
GO

-- Q5. Return details with customer, product and store.
SELECT r.ReturnID,r.ReturnDate,c.CustomerName,p.ProductName,st.StoreName,
       r.ReturnQuantity,r.ReturnReason
FROM dbo.Returns r
JOIN dbo.Sales s ON s.SaleID=r.SaleID
JOIN dbo.Customers c ON c.CustomerID=s.CustomerID
JOIN dbo.Products p ON p.ProductID=s.ProductID
JOIN dbo.Stores st ON st.StoreID=s.StoreID
ORDER BY r.ReturnID;
GO

-- Q6. Refund totals by region, including stores with no refunds.
SELECT st.Region,COALESCE(SUM(rf.RefundAmount),0) AS RegionRefundTotal
FROM dbo.Stores st
LEFT JOIN dbo.Sales s ON s.StoreID=st.StoreID
LEFT JOIN dbo.Returns r ON r.SaleID=s.SaleID
LEFT JOIN dbo.Refunds rf ON rf.ReturnID=r.ReturnID
GROUP BY st.Region
ORDER BY st.Region;
GO

-- Q7. Products with no returns.
SELECT p.ProductID,p.ProductName
FROM dbo.Products p
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.Sales s
    JOIN dbo.Returns r ON r.SaleID=s.SaleID
    WHERE s.ProductID=p.ProductID
);
GO

-- Q8. Stores whose refund total is above the average refund total of stores in the same region.
WITH StoreRefunds AS (
    SELECT st.StoreID,st.StoreName,st.Region,COALESCE(SUM(rf.RefundAmount),0) AS RefundTotal
    FROM dbo.Stores st
    LEFT JOIN dbo.Sales s ON s.StoreID=st.StoreID
    LEFT JOIN dbo.Returns r ON r.SaleID=s.SaleID
    LEFT JOIN dbo.Refunds rf ON rf.ReturnID=r.ReturnID
    GROUP BY st.StoreID,st.StoreName,st.Region
)
SELECT sr.StoreName,sr.Region,sr.RefundTotal
FROM StoreRefunds sr
WHERE sr.RefundTotal > (
    SELECT AVG(CAST(other.RefundTotal AS DECIMAL(12,2)))
    FROM StoreRefunds other
    WHERE other.Region=sr.Region
)
ORDER BY sr.Region,sr.RefundTotal DESC;
GO

-- Q9. Sales and return ratio by store.
SELECT st.StoreName,SUM(s.Quantity) AS UnitsSold,
       COALESCE(SUM(r.ReturnQuantity),0) AS UnitsReturned,
       CAST(100.0*COALESCE(SUM(r.ReturnQuantity),0)/NULLIF(SUM(s.Quantity),0) AS DECIMAL(6,2)) AS ReturnRatePercent
FROM dbo.Stores st
JOIN dbo.Sales s ON s.StoreID=st.StoreID
LEFT JOIN dbo.Returns r ON r.SaleID=s.SaleID
GROUP BY st.StoreName
ORDER BY ReturnRatePercent DESC;
GO

-- Q10. Refund transaction detail with original sale and return context.
SELECT rf.RefundID,rf.RefundDate,rf.RefundAmount,rf.RefundMethod,
       r.ReturnID,r.ReturnReason,s.SaleID,c.CustomerName,p.ProductName,st.StoreName
FROM dbo.Refunds rf
JOIN dbo.Returns r ON r.ReturnID=rf.ReturnID
JOIN dbo.Sales s ON s.SaleID=r.SaleID
JOIN dbo.Customers c ON c.CustomerID=s.CustomerID
JOIN dbo.Products p ON p.ProductID=s.ProductID
JOIN dbo.Stores st ON st.StoreID=s.StoreID
ORDER BY rf.RefundDate,rf.RefundID;
GO

-- IN example: customers who have made at least one return.
SELECT CustomerID,CustomerName
FROM dbo.Customers
WHERE CustomerID IN (
    SELECT s.CustomerID FROM dbo.Sales s JOIN dbo.Returns r ON r.SaleID=s.SaleID
);
GO

-- NOT IN demonstration with NULL pitfall.
-- This CTE intentionally adds a NULL customer key to the subquery result.
-- NOT IN then returns zero rows because comparisons with NULL are UNKNOWN.
WITH ReturnCustomerKeys AS (
    SELECT s.CustomerID FROM dbo.Sales s JOIN dbo.Returns r ON r.SaleID=s.SaleID
    UNION ALL SELECT CAST(NULL AS INT)
)
SELECT c.CustomerID,c.CustomerName
FROM dbo.Customers c
WHERE c.CustomerID NOT IN (SELECT CustomerID FROM ReturnCustomerKeys);
GO

-- Correct version: NOT EXISTS does not suffer from the NULL in the subquery list.
WITH ReturnCustomerKeys AS (
    SELECT s.CustomerID FROM dbo.Sales s JOIN dbo.Returns r ON r.SaleID=s.SaleID
    UNION ALL SELECT CAST(NULL AS INT)
)
SELECT c.CustomerID,c.CustomerName
FROM dbo.Customers c
WHERE NOT EXISTS (
    SELECT 1 FROM ReturnCustomerKeys x WHERE x.CustomerID=c.CustomerID
);
GO

-- ANY: stores whose refund total is greater than ANY other store's refund total in the same region.
WITH StoreRefunds AS (
    SELECT st.StoreID,st.StoreName,st.Region,COALESCE(SUM(rf.RefundAmount),0) AS RefundTotal
    FROM dbo.Stores st
    LEFT JOIN dbo.Sales s ON s.StoreID=st.StoreID
    LEFT JOIN dbo.Returns r ON r.SaleID=s.SaleID
    LEFT JOIN dbo.Refunds rf ON rf.ReturnID=r.ReturnID
    GROUP BY st.StoreID,st.StoreName,st.Region
)
SELECT currentStore.StoreName,currentStore.Region,currentStore.RefundTotal
FROM StoreRefunds currentStore
WHERE currentStore.RefundTotal > ANY (
    SELECT otherStore.RefundTotal
    FROM StoreRefunds otherStore
    WHERE otherStore.Region=currentStore.Region
      AND otherStore.StoreID<>currentStore.StoreID
);
GO

-- ALL: stores whose refund total is greater than ALL other store refund totals in the same region.
WITH StoreRefunds AS (
    SELECT st.StoreID,st.StoreName,st.Region,COALESCE(SUM(rf.RefundAmount),0) AS RefundTotal
    FROM dbo.Stores st
    LEFT JOIN dbo.Sales s ON s.StoreID=st.StoreID
    LEFT JOIN dbo.Returns r ON r.SaleID=s.SaleID
    LEFT JOIN dbo.Refunds rf ON rf.ReturnID=r.ReturnID
    GROUP BY st.StoreID,st.StoreName,st.Region
)
SELECT currentStore.StoreName,currentStore.Region,currentStore.RefundTotal
FROM StoreRefunds currentStore
WHERE currentStore.RefundTotal > ALL (
    SELECT otherStore.RefundTotal
    FROM StoreRefunds otherStore
    WHERE otherStore.Region=currentStore.Region
      AND otherStore.StoreID<>currentStore.StoreID
);
GO

-- Nested subquery 1: product(s) with the second-highest total refund value.
SELECT ProductName,ProductRefundTotal
FROM (
    SELECT p.ProductName,SUM(rf.RefundAmount) AS ProductRefundTotal
    FROM dbo.Products p
    JOIN dbo.Sales s ON s.ProductID=p.ProductID
    JOIN dbo.Returns r ON r.SaleID=s.SaleID
    JOIN dbo.Refunds rf ON rf.ReturnID=r.ReturnID
    GROUP BY p.ProductName
) AS ProductTotals
WHERE ProductRefundTotal=(
    SELECT MAX(ProductRefundTotal)
    FROM (
        SELECT SUM(rf.RefundAmount) AS ProductRefundTotal
        FROM dbo.Sales s
        JOIN dbo.Returns r ON r.SaleID=s.SaleID
        JOIN dbo.Refunds rf ON rf.ReturnID=r.ReturnID
        GROUP BY s.ProductID
    ) AS AllProductTotals
    WHERE ProductRefundTotal < (
        SELECT MAX(ProductRefundTotal)
        FROM (
            SELECT SUM(rf.RefundAmount) AS ProductRefundTotal
            FROM dbo.Sales s
            JOIN dbo.Returns r ON r.SaleID=s.SaleID
            JOIN dbo.Refunds rf ON rf.ReturnID=r.ReturnID
            GROUP BY s.ProductID
        ) AS HighestProductTotals
    )
);
GO

-- Nested subquery 2: stores whose refund total is greater than the average store refund total.
SELECT StoreName,RefundTotal
FROM (
    SELECT st.StoreName,SUM(rf.RefundAmount) AS RefundTotal
    FROM dbo.Stores st
    JOIN dbo.Sales s ON s.StoreID=st.StoreID
    JOIN dbo.Returns r ON r.SaleID=s.SaleID
    JOIN dbo.Refunds rf ON rf.ReturnID=r.ReturnID
    GROUP BY st.StoreName
) AS StoreTotals
WHERE RefundTotal > (
    SELECT AVG(CAST(RefundTotal AS DECIMAL(12,2)))
    FROM (
        SELECT SUM(rf.RefundAmount) AS RefundTotal
        FROM dbo.Stores st
        JOIN dbo.Sales s ON s.StoreID=st.StoreID
        JOIN dbo.Returns r ON r.SaleID=s.SaleID
        JOIN dbo.Refunds rf ON rf.ReturnID=r.ReturnID
        GROUP BY st.StoreID
    ) AS AverageStoreTotals
);
GO
