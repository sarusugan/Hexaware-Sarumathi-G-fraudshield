/*
Day 9 - Set 1: Retail Order Fulfilment
SQL Server 2025
Run this file first in SSMS or a SQL Server query editor.
It creates a self-contained practice database and sample data.
*/
IF DB_ID(N'Day9_RetailFulfilment') IS NULL
    CREATE DATABASE Day9_RetailFulfilment;
GO
USE Day9_RetailFulfilment;
GO

-- Re-runnable practice setup: remove dependent objects in safe order.
DROP VIEW IF EXISTS dbo.vw_order_summary;
DROP VIEW IF EXISTS dbo.vw_low_stock;
DROP VIEW IF EXISTS dbo.vw_active_products;
DROP FUNCTION IF EXISTS dbo.fn_OrderTotalWithTax;
DROP FUNCTION IF EXISTS dbo.fn_CustomerOrders;
DROP PROCEDURE IF EXISTS dbo.usp_PlaceOrder;
DROP PROCEDURE IF EXISTS dbo.usp_AddPendingOrderFollowUps_Cursor;
DROP PROCEDURE IF EXISTS dbo.usp_AddPendingOrderFollowUps_SetBased;
GO

DROP TABLE IF EXISTS dbo.OrderFollowUps;
DROP TABLE IF EXISTS dbo.OrderLines;
DROP TABLE IF EXISTS dbo.Orders;
DROP TABLE IF EXISTS dbo.Products;
DROP TABLE IF EXISTS dbo.Suppliers;
DROP TABLE IF EXISTS dbo.Customers;
GO

CREATE TABLE dbo.Customers
(
    CustomerID   int IDENTITY(1,1) PRIMARY KEY,
    CustomerName nvarchar(100) NOT NULL,
    Email        nvarchar(200) NOT NULL UNIQUE
);

CREATE TABLE dbo.Suppliers
(
    SupplierID   int IDENTITY(1,1) PRIMARY KEY,
    SupplierName nvarchar(100) NOT NULL
);

CREATE TABLE dbo.Products
(
    ProductID   int IDENTITY(1,1) PRIMARY KEY,
    ProductName nvarchar(100) NOT NULL,
    UnitPrice   decimal(10,2) NOT NULL CHECK (UnitPrice >= 0),
    CostPrice   decimal(10,2) NOT NULL CHECK (CostPrice >= 0),
    SupplierID  int NOT NULL,
    StockQty    int NOT NULL CHECK (StockQty >= 0),
    ReorderLevel int NOT NULL CHECK (ReorderLevel >= 0),
    IsActive    bit NOT NULL CONSTRAINT DF_Products_IsActive DEFAULT (1),
    CONSTRAINT FK_Products_Suppliers FOREIGN KEY (SupplierID)
        REFERENCES dbo.Suppliers(SupplierID)
);

CREATE TABLE dbo.Orders
(
    OrderID     int IDENTITY(1001,1) PRIMARY KEY,
    CustomerID  int NOT NULL,
    OrderDate   datetime2(0) NOT NULL CONSTRAINT DF_Orders_OrderDate DEFAULT (SYSDATETIME()),
    Status      varchar(20) NOT NULL CONSTRAINT DF_Orders_Status DEFAULT ('Pending'),
    CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(CustomerID),
    CONSTRAINT CK_Orders_Status CHECK (Status IN ('Pending','Processing','Shipped','Delivered','Cancelled'))
);

CREATE TABLE dbo.OrderLines
(
    OrderLineID int IDENTITY(1,1) PRIMARY KEY,
    OrderID     int NOT NULL,
    ProductID   int NOT NULL,
    Quantity    int NOT NULL CHECK (Quantity > 0),
    UnitPrice   decimal(10,2) NOT NULL CHECK (UnitPrice >= 0),
    CONSTRAINT FK_OrderLines_Orders FOREIGN KEY (OrderID)
        REFERENCES dbo.Orders(OrderID),
    CONSTRAINT FK_OrderLines_Products FOREIGN KEY (ProductID)
        REFERENCES dbo.Products(ProductID)
);

CREATE TABLE dbo.OrderFollowUps
(
    FollowUpID   int IDENTITY(1,1) PRIMARY KEY,
    OrderID      int NOT NULL,
    FollowUpDate datetime2(0) NOT NULL CONSTRAINT DF_OrderFollowUps_Date DEFAULT (SYSDATETIME()),
    FollowUpNote nvarchar(250) NOT NULL,
    CONSTRAINT FK_OrderFollowUps_Orders FOREIGN KEY (OrderID)
        REFERENCES dbo.Orders(OrderID),
    CONSTRAINT UQ_OrderFollowUps_OrderID UNIQUE (OrderID)
);
GO

INSERT INTO dbo.Customers (CustomerName, Email)
VALUES
(N'Asha Kumar', N'asha@example.com'),
(N'Ravi Kumar', N'ravi@example.com'),
(N'Meena Raj', N'meena@example.com');

INSERT INTO dbo.Suppliers (SupplierName)
VALUES (N'Fresh Farms'), (N'City Wholesale');

INSERT INTO dbo.Products
    (ProductName, UnitPrice, CostPrice, SupplierID, StockQty, ReorderLevel, IsActive)
VALUES
(N'Rice 5 kg',       320.00, 260.00, 1, 20, 5, 1),
(N'Milk 1 litre',     60.00,  45.00, 2,  4, 8, 1),
(N'Cooking Oil 1 L', 150.00, 120.00, 2,  2, 5, 1),
(N'Wheat Flour 1 kg', 55.00,  40.00, 1, 30, 8, 1),
(N'Discontinued Tea',90.00,  65.00, 1, 10, 3, 0);

-- Older pending orders allow the cursor/set-based follow-up task to be tested.
INSERT INTO dbo.Orders (CustomerID, OrderDate, Status)
VALUES
(1, DATEADD(DAY, -5, SYSDATETIME()), 'Pending'),
(2, DATEADD(DAY, -4, SYSDATETIME()), 'Pending'),
(3, DATEADD(DAY, -1, SYSDATETIME()), 'Pending'),
(1, DATEADD(DAY, -6, SYSDATETIME()), 'Delivered');

INSERT INTO dbo.OrderLines (OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1001, 1, 1, 320.00),
(1002, 2, 2,  60.00),
(1003, 4, 3,  55.00),
(1004, 3, 1, 150.00);
GO

SELECT * FROM dbo.Customers;
SELECT * FROM dbo.Products;
SELECT * FROM dbo.Orders;
SELECT * FROM dbo.OrderLines;
GO
