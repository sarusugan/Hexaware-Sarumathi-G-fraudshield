/*
Day 8 Set 3 - Task 1
Atomic inventory reservation:
  - decrement stock
  - insert order
  - insert order lines
  - demonstrate rollback when stock is insufficient
Run 00_setup.sql first.
*/
USE RetailInventoryReservationLab;
GO
SET NOCOUNT ON;
GO

/* SUCCESSFUL RESERVATION */
DECLARE
    @CustomerName NVARCHAR(100)=N'Practice Customer',
    @ProductA INT=100,
    @ProductB INT=101,
    @QtyA INT=2,
    @QtyB INT=1,
    @OrderID BIGINT,
    @PriceA DECIMAL(12,2),
    @PriceB DECIMAL(12,2);

BEGIN TRY
    BEGIN TRANSACTION;

    -- Lock products while checking and reserving their stock.
    SELECT @PriceA=UnitPrice
    FROM dbo.Product WITH (UPDLOCK,HOLDLOCK)
    WHERE ProductID=@ProductA AND StockQuantity>=@QtyA;

    IF @PriceA IS NULL
        THROW 53001, 'Product A is missing or has insufficient stock.', 1;

    SELECT @PriceB=UnitPrice
    FROM dbo.Product WITH (UPDLOCK,HOLDLOCK)
    WHERE ProductID=@ProductB AND StockQuantity>=@QtyB;

    IF @PriceB IS NULL
        THROW 53002, 'Product B is missing or has insufficient stock.', 1;

    UPDATE dbo.Product SET StockQuantity=StockQuantity-@QtyA WHERE ProductID=@ProductA;
    IF @@ROWCOUNT<>1 THROW 53003, 'Could not reserve Product A.', 1;

    UPDATE dbo.Product SET StockQuantity=StockQuantity-@QtyB WHERE ProductID=@ProductB;
    IF @@ROWCOUNT<>1 THROW 53004, 'Could not reserve Product B.', 1;

    INSERT dbo.SalesOrder(CustomerName,OrderStatus)
    VALUES(@CustomerName,'RESERVED');
    SET @OrderID=SCOPE_IDENTITY();

    INSERT dbo.OrderLine(OrderID,ProductID,Quantity,UnitPrice)
    VALUES
      (@OrderID,@ProductA,@QtyA,@PriceA),
      (@OrderID,@ProductB,@QtyB,@PriceB);

    COMMIT TRANSACTION;
    PRINT CONCAT('Reservation committed. Order ID: ',@OrderID);
END TRY
BEGIN CATCH
    IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
    PRINT CONCAT('Reservation failed and was rolled back: ',ERROR_MESSAGE());
END CATCH;
GO

-- Verify the successful order, order lines and stock.
SELECT so.OrderID,so.OrderDate,so.CustomerName,so.OrderStatus,
       p.ProductName,ol.Quantity,ol.UnitPrice,
       CAST(ol.Quantity*ol.UnitPrice AS DECIMAL(14,2)) AS LineTotal
FROM dbo.SalesOrder so
JOIN dbo.OrderLine ol ON ol.OrderID=so.OrderID
JOIN dbo.Product p ON p.ProductID=ol.ProductID
WHERE so.CustomerName=N'Practice Customer'
ORDER BY so.OrderID,ol.OrderLineID;

SELECT ProductID,ProductName,StockQuantity
FROM dbo.Product WHERE ProductID IN (100,101);
GO

/* FAILURE TEST: deliberately request more units than available.
   Both products are checked before changes; then a forced stock failure is
   raised after the first product decrement to prove rollback of earlier work.
*/
DECLARE
    @FailProductA INT=100,
    @FailProductB INT=103,
    @FailQtyA INT=3,
    @FailQtyB INT=999999,
    @BeforeA INT,
    @BeforeB INT,
    @AfterA INT,
    @AfterB INT,
    @FailOrderID BIGINT;

SELECT @BeforeA=StockQuantity FROM dbo.Product WHERE ProductID=@FailProductA;
SELECT @BeforeB=StockQuantity FROM dbo.Product WHERE ProductID=@FailProductB;

BEGIN TRY
    BEGIN TRANSACTION;

    -- Reserve the first product successfully.
    UPDATE dbo.Product WITH (UPDLOCK,HOLDLOCK)
       SET StockQuantity=StockQuantity-@FailQtyA
       WHERE ProductID=@FailProductA AND StockQuantity>=@FailQtyA;

    IF @@ROWCOUNT<>1 THROW 53010, 'First product has insufficient stock.', 1;

    -- This second decrement intentionally cannot satisfy the stock predicate.
    UPDATE dbo.Product WITH (UPDLOCK,HOLDLOCK)
       SET StockQuantity=StockQuantity-@FailQtyB
       WHERE ProductID=@FailProductB AND StockQuantity>=@FailQtyB;

    IF @@ROWCOUNT<>1 THROW 53011, 'DELIBERATE INSUFFICIENT STOCK: second product cannot be reserved.', 1;

    INSERT dbo.SalesOrder(CustomerName,OrderStatus)
    VALUES(N'Rollback Test Customer','RESERVED');
    SET @FailOrderID=SCOPE_IDENTITY();

    INSERT dbo.OrderLine(OrderID,ProductID,Quantity,UnitPrice)
    SELECT @FailOrderID,ProductID,@FailQtyA,UnitPrice
    FROM dbo.Product WHERE ProductID=@FailProductA;

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
    PRINT CONCAT('EXPECTED FAILURE TEST: ',ERROR_MESSAGE());
END CATCH;

SELECT @AfterA=StockQuantity FROM dbo.Product WHERE ProductID=@FailProductA;
SELECT @AfterB=StockQuantity FROM dbo.Product WHERE ProductID=@FailProductB;

SELECT
    @BeforeA AS ProductAStockBefore,
    @AfterA AS ProductAStockAfter,
    @BeforeB AS ProductBStockBefore,
    @AfterB AS ProductBStockAfter,
    CASE WHEN @BeforeA=@AfterA AND @BeforeB=@AfterB
         THEN 'PASS - insufficient-stock rollback restored all stock'
         ELSE 'FAIL - stock changed'
    END AS RollbackEvidence;

SELECT COUNT(*) AS FailedOrderRows
FROM dbo.SalesOrder
WHERE CustomerName=N'Rollback Test Customer';
GO
