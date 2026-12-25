-- DAY 6 - SET 1
-- RETAIL SALES REPORTING
-- SQL SERVER 2025

IF DB_ID('RetailSalesDB') IS NULL
BEGIN
    CREATE DATABASE RetailSalesDB;
END;
GO

USE RetailSalesDB;
GO

-- 1. CUSTOMERS TABLE
CREATE TABLE dbo.Customers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    City VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NULL
);
GO

-- 2. PRODUCTS TABLE
CREATE TABLE dbo.Products
(
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,

    CONSTRAINT CK_Products_Price
        CHECK (Price >= 0)
);
GO

-- 3. ORDERS TABLE
CREATE TABLE dbo.Orders
(
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,

    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(CustomerID)
);
GO

-- 4. ORDER ITEMS TABLE
CREATE TABLE dbo.Order_Items
(
    OrderItemID INT PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,

    CONSTRAINT CK_OrderItems_Quantity
        CHECK (Quantity > 0),

    CONSTRAINT CK_OrderItems_UnitPrice
        CHECK (UnitPrice >= 0),

    CONSTRAINT FK_OrderItems_Orders
        FOREIGN KEY (OrderID)
        REFERENCES dbo.Orders(OrderID),

    CONSTRAINT FK_OrderItems_Products
        FOREIGN KEY (ProductID)
        REFERENCES dbo.Products(ProductID)
);
GO

-- 5. PAYMENTS TABLE
CREATE TABLE dbo.Payments
(
    PaymentID INT PRIMARY KEY,
    OrderID INT NOT NULL UNIQUE,
    PaymentDate DATE NULL,
    Amount DECIMAL(10,2) NULL,
    PaymentStatus VARCHAR(20) NULL,

    CONSTRAINT FK_Payments_Orders
        FOREIGN KEY (OrderID)
        REFERENCES dbo.Orders(OrderID),

    CONSTRAINT CK_Payments_Amount
        CHECK (Amount IS NULL OR Amount >= 0)
);
GO

-- VERIFY TABLES
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
GO
USE RetailSalesDB;
GO

SELECT COUNT(*) AS TotalCustomers FROM Customers;
SELECT COUNT(*) AS TotalProducts FROM Products;
SELECT COUNT(*) AS TotalOrders FROM Orders;
SELECT COUNT(*) AS TotalOrderItems FROM Order_Items;
SELECT COUNT(*) AS TotalPayments FROM Payments;