

CREATE DATABASE IF NOT EXISTS RetailInventoryDB;

USE RetailInventoryDB;

-- 1. CATEGORY TABLE
CREATE TABLE Category (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL UNIQUE
);

-- 2. SUPPLIER TABLE
CREATE TABLE Supplier (
    SupplierID INT PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL,
    Phone VARCHAR(15) NOT NULL UNIQUE
);

-- 3. WAREHOUSE TABLE
CREATE TABLE Warehouse (
    WarehouseID INT PRIMARY KEY,
    WarehouseName VARCHAR(100) NOT NULL UNIQUE
);

-- 4. PRODUCT TABLE
CREATE TABLE Product (
    SKU INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    CategoryID INT NOT NULL,
    SupplierID INT NOT NULL,

    CONSTRAINT fk_product_category
        FOREIGN KEY (CategoryID)
        REFERENCES Category(CategoryID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_product_supplier
        FOREIGN KEY (SupplierID)
        REFERENCES Supplier(SupplierID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- 5. INVENTORY TABLE
CREATE TABLE Inventory (
    SKU INT NOT NULL,
    WarehouseID INT NOT NULL,
    Quantity INT NOT NULL DEFAULT 0,
    ReorderLevel INT NOT NULL DEFAULT 5,

    PRIMARY KEY (SKU, WarehouseID),

    CONSTRAINT chk_quantity
        CHECK (Quantity >= 0),

    CONSTRAINT chk_reorder
        CHECK (ReorderLevel >= 0),

    CONSTRAINT fk_inventory_product
        FOREIGN KEY (SKU)
        REFERENCES Product(SKU)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CONSTRAINT fk_inventory_warehouse
        FOREIGN KEY (WarehouseID)
        REFERENCES Warehouse(WarehouseID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- VERIFY TABLE CREATION
SHOW TABLES;

-- CHECK TABLE STRUCTURES
DESCRIBE Category;
DESCRIBE Supplier;
DESCRIBE Warehouse;
DESCRIBE Product;
DESCRIBE Inventory;
