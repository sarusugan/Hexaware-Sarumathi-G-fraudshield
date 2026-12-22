-- DAY 7 - SET 3: RETAIL RETURNS AND REFUNDS
-- SQL Server 2025 / T-SQL
-- Run first. This script drops and recreates RetailReturnsDB.

USE master;
GO
IF DB_ID(N'RetailReturnsDB') IS NOT NULL
BEGIN
    ALTER DATABASE RetailReturnsDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE RetailReturnsDB;
END;
GO
CREATE DATABASE RetailReturnsDB;
GO
USE RetailReturnsDB;
GO

CREATE TABLE dbo.Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    City VARCHAR(60) NOT NULL,
    Email VARCHAR(120) NOT NULL UNIQUE
);

CREATE TABLE dbo.Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(60) NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0)
);

CREATE TABLE dbo.Stores (
    StoreID INT PRIMARY KEY,
    StoreName VARCHAR(100) NOT NULL,
    City VARCHAR(60) NOT NULL,
    Region VARCHAR(40) NOT NULL
);

CREATE TABLE dbo.Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100) NOT NULL,
    JobTitle VARCHAR(60) NOT NULL,
    StoreID INT NOT NULL,
    ManagerID INT NULL,
    CONSTRAINT FK_Employees_Stores FOREIGN KEY (StoreID) REFERENCES dbo.Stores(StoreID),
    CONSTRAINT FK_Employees_Manager FOREIGN KEY (ManagerID) REFERENCES dbo.Employees(EmployeeID)
);

CREATE TABLE dbo.Sales (
    SaleID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    ProductID INT NOT NULL,
    StoreID INT NOT NULL,
    EmployeeID INT NOT NULL,
    SaleDate DATE NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
    CONSTRAINT FK_Sales_Customers FOREIGN KEY (CustomerID) REFERENCES dbo.Customers(CustomerID),
    CONSTRAINT FK_Sales_Products FOREIGN KEY (ProductID) REFERENCES dbo.Products(ProductID),
    CONSTRAINT FK_Sales_Stores FOREIGN KEY (StoreID) REFERENCES dbo.Stores(StoreID),
    CONSTRAINT FK_Sales_Employees FOREIGN KEY (EmployeeID) REFERENCES dbo.Employees(EmployeeID)
);

CREATE TABLE dbo.Returns (
    ReturnID INT PRIMARY KEY,
    SaleID INT NOT NULL,
    ReturnDate DATE NOT NULL,
    ReturnQuantity INT NOT NULL CHECK (ReturnQuantity > 0),
    ReturnReason VARCHAR(100) NOT NULL,
    CONSTRAINT FK_Returns_Sales FOREIGN KEY (SaleID) REFERENCES dbo.Sales(SaleID)
);

CREATE TABLE dbo.Refunds (
    RefundID INT PRIMARY KEY,
    ReturnID INT NOT NULL,
    RefundDate DATE NOT NULL,
    RefundAmount DECIMAL(10,2) NOT NULL CHECK (RefundAmount >= 0),
    RefundMethod VARCHAR(30) NOT NULL,
    CONSTRAINT FK_Refunds_Returns FOREIGN KEY (ReturnID) REFERENCES dbo.Returns(ReturnID)
);
GO
