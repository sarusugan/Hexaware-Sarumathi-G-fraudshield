-- DAY 5 - SET 1 - TASK 2
-- RETAIL INVENTORY DATABASE

-- Create database if it does not exist
IF DB_ID('RetailInventoryDB') IS NULL
BEGIN
    CREATE DATABASE RetailInventoryDB;
END;
GO

USE RetailInventoryDB;
GO

-- 1. CATEGORY TABLE
CREATE TABLE Category
(
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL UNIQUE
);
GO

-- 2. SUPPLIER TABLE
CREATE TABLE Supplier
(
    SupplierID INT PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL,
    Phone VARCHAR(15) NOT NULL UNIQUE
);
GO

-- 3. WAREHOUSE TABLE
CREATE TABLE Warehouse
(
    WarehouseID INT PRIMARY KEY,
    WarehouseName VARCHAR(100) NOT NULL UNIQUE
);
GO

-- 4. PRODUCT TABLE
CREATE TABLE Product
(
    SKU INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    CategoryID INT NOT NULL,
    SupplierID INT NOT NULL,

    CONSTRAINT FK_Product_Category
        FOREIGN KEY (CategoryID)
        REFERENCES Category(CategoryID)
        ON UPDATE CASCADE
        ON DELETE NO ACTION,

    CONSTRAINT FK_Product_Supplier
        FOREIGN KEY (SupplierID)
        REFERENCES Supplier(SupplierID)
        ON UPDATE CASCADE
        ON DELETE NO ACTION
);
GO

-- 5. INVENTORY TABLE
CREATE TABLE Inventory
(
    SKU INT NOT NULL,
    WarehouseID INT NOT NULL,

    Quantity INT NOT NULL
        CONSTRAINT DF_Inventory_Quantity DEFAULT 0,

    ReorderLevel INT NOT NULL
        CONSTRAINT DF_Inventory_Reorder DEFAULT 5,

    CONSTRAINT PK_Inventory
        PRIMARY KEY (SKU, WarehouseID),

    CONSTRAINT CHK_Quantity
        CHECK (Quantity >= 0),

    CONSTRAINT CHK_Reorder
        CHECK (ReorderLevel >= 0),

    CONSTRAINT FK_Inventory_Product
        FOREIGN KEY (SKU)
        REFERENCES Product(SKU)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CONSTRAINT FK_Inventory_Warehouse
        FOREIGN KEY (WarehouseID)
        REFERENCES Warehouse(WarehouseID)
        ON UPDATE CASCADE
        ON DELETE NO ACTION
);
GO

-- VERIFY TABLES
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';
GO