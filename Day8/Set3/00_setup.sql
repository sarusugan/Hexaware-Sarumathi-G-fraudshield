/*
Day 8 Set 3 - Retail Inventory Reservation
SQL Server 2025 / T-SQL
Supporting setup: creates practice database, tables and sample data.
*/
IF DB_ID(N'RetailInventoryReservationLab') IS NULL
    CREATE DATABASE RetailInventoryReservationLab;
GO
USE RetailInventoryReservationLab;
GO

IF OBJECT_ID(N'dbo.OrderLine', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.OrderLine
    (
        OrderLineID BIGINT IDENTITY(1,1) NOT NULL CONSTRAINT PK_OrderLine PRIMARY KEY,
        OrderID BIGINT NOT NULL,
        ProductID INT NOT NULL,
        Quantity INT NOT NULL,
        UnitPrice DECIMAL(12,2) NOT NULL,
        CONSTRAINT CK_OrderLine_Quantity CHECK (Quantity > 0),
        CONSTRAINT CK_OrderLine_UnitPrice CHECK (UnitPrice > 0)
    );
END;
GO

IF OBJECT_ID(N'dbo.SalesOrder', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.SalesOrder
    (
        OrderID BIGINT IDENTITY(1,1) NOT NULL CONSTRAINT PK_SalesOrder PRIMARY KEY,
        OrderDate DATETIME2(0) NOT NULL CONSTRAINT DF_SalesOrder_Date DEFAULT SYSUTCDATETIME(),
        CustomerName NVARCHAR(100) NOT NULL,
        OrderStatus VARCHAR(15) NOT NULL,
        CONSTRAINT CK_SalesOrder_Status CHECK (OrderStatus IN ('RESERVED','PAID','CANCELLED'))
    );
END;
GO

IF OBJECT_ID(N'dbo.Category', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Category
    (
        CategoryID INT NOT NULL CONSTRAINT PK_Category PRIMARY KEY,
        CategoryName NVARCHAR(80) NOT NULL CONSTRAINT UQ_Category_Name UNIQUE
    );
END;
GO

IF OBJECT_ID(N'dbo.Product', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Product
    (
        ProductID INT NOT NULL CONSTRAINT PK_Product PRIMARY KEY,
        ProductName NVARCHAR(120) NOT NULL,
        CategoryID INT NOT NULL,
        StockQuantity INT NOT NULL,
        UnitPrice DECIMAL(12,2) NOT NULL,
        CONSTRAINT FK_Product_Category FOREIGN KEY (CategoryID) REFERENCES dbo.Category(CategoryID),
        CONSTRAINT CK_Product_Stock CHECK (StockQuantity >= 0),
        CONSTRAINT CK_Product_Price CHECK (UnitPrice > 0)
    );
END;
GO

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name=N'FK_OrderLine_Order')
    ALTER TABLE dbo.OrderLine ADD CONSTRAINT FK_OrderLine_Order
      FOREIGN KEY (OrderID) REFERENCES dbo.SalesOrder(OrderID);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name=N'FK_OrderLine_Product')
    ALTER TABLE dbo.OrderLine ADD CONSTRAINT FK_OrderLine_Product
      FOREIGN KEY (ProductID) REFERENCES dbo.Product(ProductID);
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Category WHERE CategoryID=10)
BEGIN
    INSERT dbo.Category(CategoryID, CategoryName)
    VALUES (10,N'Electronics'),(20,N'Home Appliances'),(30,N'Books');
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Product WHERE ProductID=100)
BEGIN
    INSERT dbo.Product(ProductID,ProductName,CategoryID,StockQuantity,UnitPrice)
    VALUES
      (100,N'Wireless Mouse',10,40,799.00),
      (101,N'Keyboard',10,25,1499.00),
      (102,N'USB-C Hub',10,12,2299.00),
      (103,N'Webcam',10,8,3199.00),
      (104,N'Bluetooth Speaker',10,30,1899.00),
      (200,N'Mixer Grinder',20,18,3499.00),
      (201,N'Electric Kettle',20,10,1299.00),
      (202,N'Induction Cooktop',20,6,2799.00),
      (203,N'Air Fryer',20,14,5999.00),
      (300,N'SQL Fundamentals',30,50,599.00),
      (301,N'Python Basics',30,35,699.00),
      (302,N'Data Structures',30,20,899.00),
      (303,N'Database Design',30,9,999.00);
END;
GO

/*
Seed historical sales over several months so the ranking and LEAD/LAG
reports show useful output. Insert only once, identified by a seed customer.
*/
IF NOT EXISTS (SELECT 1 FROM dbo.SalesOrder WHERE CustomerName=N'SEED-HISTORY')
BEGIN
    DECLARE @SeedOrders TABLE
    (
        ProductID INT,
        Qty INT,
        Price DECIMAL(12,2),
        OrderDate DATETIME2(0)
    );

    INSERT @SeedOrders(ProductID,Qty,Price,OrderDate)
    VALUES
      (100,5,799.00,'2026-09-05'),(101,3,1499.00,'2026-09-12'),
      (102,2,2299.00,'2026-09-18'),(104,4,1899.00,'2026-09-22'),
      (200,2,3499.00,'2026-09-10'),(201,5,1299.00,'2026-09-20'),
      (203,1,5999.00,'2026-09-25'),(300,8,599.00,'2026-09-08'),
      (301,6,699.00,'2026-09-16'),(302,3,899.00,'2026-09-26'),

      (100,8,799.00,'2026-10-04'),(101,5,1499.00,'2026-10-11'),
      (103,2,3199.00,'2026-10-19'),(104,6,1899.00,'2026-10-24'),
      (200,4,3499.00,'2026-10-06'),(202,3,2799.00,'2026-10-17'),
      (203,2,5999.00,'2026-10-28'),(300,10,599.00,'2026-10-03'),
      (301,9,699.00,'2026-10-14'),(303,4,999.00,'2026-10-27'),

      (100,4,799.00,'2026-11-02'),(101,7,1499.00,'2026-11-09'),
      (102,5,2299.00,'2026-11-15'),(103,3,3199.00,'2026-11-23'),
      (200,3,3499.00,'2026-11-05'),(201,7,1299.00,'2026-11-13'),
      (202,4,2799.00,'2026-11-21'),(300,7,599.00,'2026-11-04'),
      (302,8,899.00,'2026-11-18'),(303,5,999.00,'2026-11-26'),

      (100,10,799.00,'2026-12-03'),(101,4,1499.00,'2026-12-08'),
      (102,6,2299.00,'2026-12-12'),(104,5,1899.00,'2026-12-19'),
      (200,6,3499.00,'2026-12-02'),(201,3,1299.00,'2026-12-11'),
      (203,4,5999.00,'2026-12-20'),(300,12,599.00,'2026-12-01'),
      (301,5,699.00,'2026-12-10'),(302,6,899.00,'2026-12-21');

    DECLARE @SeedProduct INT, @SeedQty INT, @SeedPrice DECIMAL(12,2), @SeedDate DATETIME2(0);
    DECLARE seed_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT ProductID,Qty,Price,OrderDate FROM @SeedOrders ORDER BY OrderDate,ProductID;
    OPEN seed_cursor;
    FETCH NEXT FROM seed_cursor INTO @SeedProduct,@SeedQty,@SeedPrice,@SeedDate;
    WHILE @@FETCH_STATUS=0
    BEGIN
        INSERT dbo.SalesOrder(OrderDate,CustomerName,OrderStatus)
        VALUES (@SeedDate,N'SEED-HISTORY','PAID');

        DECLARE @NewSeedOrderID BIGINT = SCOPE_IDENTITY();
        INSERT dbo.OrderLine(OrderID,ProductID,Quantity,UnitPrice)
        VALUES (@NewSeedOrderID,@SeedProduct,@SeedQty,@SeedPrice);

        FETCH NEXT FROM seed_cursor INTO @SeedProduct,@SeedQty,@SeedPrice,@SeedDate;
    END;
    CLOSE seed_cursor;
    DEALLOCATE seed_cursor;
END;
GO

SELECT ProductID,ProductName,CategoryID,StockQuantity,UnitPrice
FROM dbo.Product ORDER BY CategoryID,ProductID;

SELECT COUNT(*) AS SeedOrderCount, MIN(OrderDate) AS FirstSale, MAX(OrderDate) AS LastSale
FROM dbo.SalesOrder WHERE CustomerName=N'SEED-HISTORY';
GO
