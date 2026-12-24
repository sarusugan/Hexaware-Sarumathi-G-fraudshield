/*
Day 9 - Set 1 - cursor.sql
Run after 00_setup.sql.
*/
USE Day9_RetailFulfilment;
GO

-- Task 4A: Cursor-based approach.
-- Adds one follow-up for each Pending order older than 3 days.
-- The unique constraint and NOT EXISTS check prevent duplicate follow-ups.
CREATE OR ALTER PROCEDURE dbo.usp_AddPendingOrderFollowUps_Cursor
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @OrderID int;

    DECLARE pending_order_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT o.OrderID
        FROM dbo.Orders AS o
        WHERE o.Status = 'Pending'
          AND o.OrderDate < DATEADD(DAY, -3, SYSDATETIME())
          AND NOT EXISTS
          (
              SELECT 1
              FROM dbo.OrderFollowUps AS f
              WHERE f.OrderID = o.OrderID
          );

    OPEN pending_order_cursor;
    FETCH NEXT FROM pending_order_cursor INTO @OrderID;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        INSERT INTO dbo.OrderFollowUps (OrderID, FollowUpNote)
        VALUES (@OrderID, N'Follow up: order has been pending for more than three days.');

        FETCH NEXT FROM pending_order_cursor INTO @OrderID;
    END;

    CLOSE pending_order_cursor;
    DEALLOCATE pending_order_cursor;
END;
GO

-- Task 4B: Set-based equivalent.
CREATE OR ALTER PROCEDURE dbo.usp_AddPendingOrderFollowUps_SetBased
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.OrderFollowUps (OrderID, FollowUpNote)
    SELECT
        o.OrderID,
        N'Follow up: order has been pending for more than three days.'
    FROM dbo.Orders AS o
    WHERE o.Status = 'Pending'
      AND o.OrderDate < DATEADD(DAY, -3, SYSDATETIME())
      AND NOT EXISTS
      (
          SELECT 1
          FROM dbo.OrderFollowUps AS f
          WHERE f.OrderID = o.OrderID
      );
END;
GO

-- Demonstrate cursor method. Run only one method at a time for a clean comparison.
EXEC dbo.usp_AddPendingOrderFollowUps_Cursor;
SELECT * FROM dbo.OrderFollowUps ORDER BY OrderID;
GO

-- To compare the set-based method, clear the practice follow-ups and run it:
-- DELETE FROM dbo.OrderFollowUps;
-- EXEC dbo.usp_AddPendingOrderFollowUps_SetBased;
-- SELECT * FROM dbo.OrderFollowUps ORDER BY OrderID;
GO

-- Cursor versus set-based note:
-- Cursor: processes qualifying rows one at a time; useful when each row needs
-- different procedural handling, but usually has more overhead.
-- Set-based: performs the qualifying insert as one relational statement;
-- usually simpler and faster for the same uniform operation.
-- Measure on the same data and environment; do not claim a timing result without
-- actually running and recording it.
