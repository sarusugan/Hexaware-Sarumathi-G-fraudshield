-- DAY 7 - SET 1: LOGISTICS SHIPMENT ANALYSIS
-- SQL Server 2025 / T-SQL
-- Run first. This script drops and recreates LogisticsDB.

USE master;
GO
IF DB_ID(N'LogisticsDB') IS NOT NULL
BEGIN
    ALTER DATABASE LogisticsDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE LogisticsDB;
END;
GO
CREATE DATABASE LogisticsDB;
GO
USE LogisticsDB;
GO

CREATE TABLE dbo.Hubs (
    HubID INT PRIMARY KEY,
    HubName VARCHAR(80) NOT NULL,
    City VARCHAR(60) NOT NULL,
    Region VARCHAR(40) NOT NULL
);

CREATE TABLE dbo.Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    City VARCHAR(60) NOT NULL,
    Email VARCHAR(120) NOT NULL UNIQUE
);

CREATE TABLE dbo.Carriers (
    CarrierID INT PRIMARY KEY,
    CarrierName VARCHAR(100) NOT NULL,
    ServiceType VARCHAR(40) NOT NULL
);

CREATE TABLE dbo.Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100) NOT NULL,
    JobTitle VARCHAR(60) NOT NULL,
    ManagerID INT NULL,
    CONSTRAINT FK_Employees_Manager
        FOREIGN KEY (ManagerID) REFERENCES dbo.Employees(EmployeeID)
);

CREATE TABLE dbo.Shipments (
    ShipmentID INT PRIMARY KEY,
    TrackingNumber VARCHAR(30) NOT NULL UNIQUE,
    CustomerID INT NOT NULL,
    CarrierID INT NOT NULL,
    OriginHubID INT NOT NULL,
    DestinationHubID INT NOT NULL,
    EmployeeID INT NOT NULL,
    ShipDate DATE NOT NULL,
    ExpectedDeliveryDate DATE NOT NULL,
    ActualDeliveryDate DATE NULL,
    ShippingCost DECIMAL(10,2) NOT NULL CHECK (ShippingCost >= 0),
    ShipmentStatus VARCHAR(20) NOT NULL,
    CONSTRAINT FK_Shipments_Customers FOREIGN KEY (CustomerID) REFERENCES dbo.Customers(CustomerID),
    CONSTRAINT FK_Shipments_Carriers FOREIGN KEY (CarrierID) REFERENCES dbo.Carriers(CarrierID),
    CONSTRAINT FK_Shipments_OriginHub FOREIGN KEY (OriginHubID) REFERENCES dbo.Hubs(HubID),
    CONSTRAINT FK_Shipments_DestinationHub FOREIGN KEY (DestinationHubID) REFERENCES dbo.Hubs(HubID),
    CONSTRAINT FK_Shipments_Employees FOREIGN KEY (EmployeeID) REFERENCES dbo.Employees(EmployeeID),
    CONSTRAINT CK_Shipments_Status CHECK (ShipmentStatus IN ('Delivered','In Transit','Delayed','Cancelled'))
);

CREATE TABLE dbo.DeliveryEvents (
    EventID INT PRIMARY KEY,
    ShipmentID INT NOT NULL,
    EventDateTime DATETIME2(0) NOT NULL,
    EventType VARCHAR(40) NOT NULL,
    EventLocation VARCHAR(100) NOT NULL,
    EventNotes VARCHAR(250) NULL,
    CONSTRAINT FK_DeliveryEvents_Shipments FOREIGN KEY (ShipmentID) REFERENCES dbo.Shipments(ShipmentID)
);
GO
