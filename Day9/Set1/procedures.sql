/*
Day 9 - Set 1 - procedures.sql
Run after 00_setup.sql.
*/
USE Day9_RetailFulfilment;
GO

-- Task 2: Place an order, validate stock, insert order and order line,
-- decrement stock, and return the generated OrderID through an OUTPUT parameter.
CREATE OR ALTER PROCEDURE dbo.usp_PlaceOrder
    @CustomerID  int,
    @ProductID   int,
    @Quantity    int,
    @OrderNumber int OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    SET @OrderNumber = NULL;

    BEGIN TRY
        IF @Quantity <= 0
            THROW 51001, 'Quantity must be greater than zero.', 1;

        IF NOT EXISTS (SELECT 1 FROM dbo.Customers WHERE CustomerID = @CustomerID)
            THROW 51002, 'Customer does not exist.', 1;

        BEGIN TRANSACTION;

        DECLARE @UnitPrice decimal(10,2);

        -- Lock the product row while checking and reducing stock.
        SELECT @UnitPrice = UnitPrice
        FROM dbo.Products WITH (UPDLOCK, HOLDLOCK)
        WHERE ProductID = @ProductID
          AND IsActive = 1
          AND StockQty >= @Quantity;

        IF @UnitPrice IS NULL
            THROW 51003, 'Product is unavailable, inactive, or has insufficient stock.', 1;

        INSERT INTO dbo.Orders (CustomerID, Status)
        VALUES (@CustomerID, 'Pending');

        SET @OrderNumber = CONVERT(int, SCOPE_IDENTITY());

        INSERT INTO dbo.OrderLines (OrderID, ProductID, Quantity, UnitPrice)
        VALUES (@OrderNumber, @ProductID, @Quantity, @UnitPrice);

        UPDATE dbo.Products
        SET StockQty = StockQty - @Quantity
        WHERE ProductID = @ProductID;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;

        SET @OrderNumber = NULL;
        THROW;
    END CATCH
END;
GO

-- Demonstrate successful execution.
DECLARE @NewOrderNumber int;
EXEC dbo.usp_PlaceOrder
    @CustomerID = 1,
    @ProductID = 1,
    @Quantity = 2,
    @OrderNumber = @NewOrderNumber OUTPUT;

SELECT @NewOrderNumber AS NewOrderNumber;
SELECT * FROM dbo.Orders WHERE OrderID = @NewOrderNumber;
SELECT * FROM dbo.OrderLines WHERE OrderID = @NewOrderNumber;
SELECT ProductID, ProductName, StockQty FROM dbo.Products WHERE ProductID = 1;
GO

-- Task 3A: Scalar function. Uses an illustrative fixed tax rate of 18%.
CREATE OR ALTER FUNCTION dbo.fn_OrderTotalWithTax
(
    @OrderID int
)
RETURNS decimal(18,2)
AS
BEGIN
    DECLARE @Subtotal decimal(18,2);

    SELECT @Subtotal = SUM(CONVERT(decimal(18,2), Quantity * UnitPrice))
    FROM dbo.OrderLines
    WHERE OrderID = @OrderID;

    RETURN CONVERT(decimal(18,2), ISNULL(@Subtotal, 0) * 1.18);
END;
GO

-- Task 3B: Inline table-valued function for one customer's orders.
CREATE OR ALTER FUNCTION dbo.fn_CustomerOrders
(
    @CustomerID int
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        o.OrderID,
        o.CustomerID,
        o.OrderDate,
        o.Status,
        SUM(CONVERT(decimal(18,2), ol.Quantity * ol.UnitPrice)) AS Subtotal,
        CONVERT(decimal(18,2),
            SUM(CONVERT(decimal(18,2), ol.Quantity * ol.UnitPrice)) * 1.18) AS TotalWithTax
    FROM dbo.Orders AS o
    INNER JOIN dbo.OrderLines AS ol ON ol.OrderID = o.OrderID
    WHERE o.CustomerID = @CustomerID
    GROUP BY o.OrderID, o.CustomerID, o.OrderDate, o.Status
);
GO

-- Function demonstrations:
SELECT OrderID, dbo.fn_OrderTotalWithTax(OrderID) AS TotalWithTax
FROM dbo.Orders
ORDER BY OrderID;

SELECT * FROM dbo.fn_CustomerOrders(1);
GO

-- Compare: the procedure changes data and returns a newly created order number.
-- The scalar function returns one calculated value for an order.
-- The inline TVF returns a relational table of a customer's orders.
