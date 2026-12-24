/*
Day 9 - Set 1 - views.sql
Run after 00_setup.sql.
*/
USE Day9_RetailFulfilment;
GO

-- Task 1A: Order summary. Sensitive/internal cost and supplier columns are not exposed.
CREATE OR ALTER VIEW dbo.vw_order_summary
AS
SELECT
    o.OrderID,
    o.CustomerID,
    c.CustomerName,
    o.OrderDate,
    o.Status,
    SUM(ol.Quantity * ol.UnitPrice) AS Subtotal
FROM dbo.Orders AS o
INNER JOIN dbo.Customers AS c ON c.CustomerID = o.CustomerID
INNER JOIN dbo.OrderLines AS ol ON ol.OrderID = o.OrderID
GROUP BY o.OrderID, o.CustomerID, c.CustomerName, o.OrderDate, o.Status;
GO

-- Task 1B: Products at or below their reorder level.
CREATE OR ALTER VIEW dbo.vw_low_stock
AS
SELECT ProductID, ProductName, StockQty, ReorderLevel
FROM dbo.Products
WHERE IsActive = 1
  AND StockQty <= ReorderLevel;
GO

-- Task 1C: Simple updatable view with WITH CHECK OPTION.
-- Updates/inserts through this view must continue to satisfy IsActive = 1.
CREATE OR ALTER VIEW dbo.vw_active_products
AS
SELECT ProductID, ProductName, UnitPrice, StockQty, IsActive
FROM dbo.Products
WHERE IsActive = 1
WITH CHECK OPTION;
GO

-- Demonstrations:
SELECT * FROM dbo.vw_order_summary;
SELECT * FROM dbo.vw_low_stock;
SELECT * FROM dbo.vw_active_products;

-- This update is allowed because the row remains visible through the view.
UPDATE dbo.vw_active_products
SET UnitPrice = UnitPrice
WHERE ProductID = 1;

-- This update is rejected by WITH CHECK OPTION because it would make the row
-- disappear from vw_active_products. Uncomment to see the expected error.
-- UPDATE dbo.vw_active_products SET IsActive = 0 WHERE ProductID = 1;
GO
