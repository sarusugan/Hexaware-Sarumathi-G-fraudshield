/*
DAY 9 - SET 3 - cursor.sql
Run after 00_setup.sql.
*/
USE Day9_Telecom;
GO

-- Task 4A: Cursor inserts one unread notification for each prepaid subscriber
-- whose balance is below 50 currency units.
CREATE OR ALTER PROCEDURE dbo.usp_CreateLowBalanceNotifications_Cursor
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @SubscriberID int, @Balance decimal(12,2);

    DECLARE low_balance_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT SubscriberID, Balance
        FROM dbo.Subscribers
        WHERE SubscriberType = 'Prepaid'
          AND Balance < 50;

    OPEN low_balance_cursor;
    FETCH NEXT FROM low_balance_cursor INTO @SubscriberID, @Balance;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        INSERT INTO dbo.NotificationLog
            (SubscriberID, NotificationMessage, IsRead)
        VALUES
            (@SubscriberID,
             CONCAT(N'Low balance alert. Current balance: ', CONVERT(varchar(30), @Balance)),
             0);

        FETCH NEXT FROM low_balance_cursor INTO @SubscriberID, @Balance;
    END;

    CLOSE low_balance_cursor;
    DEALLOCATE low_balance_cursor;
END;
GO

-- Task 4B: Set-based INSERT...SELECT equivalent.
CREATE OR ALTER PROCEDURE dbo.usp_CreateLowBalanceNotifications_SetBased
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.NotificationLog
        (SubscriberID, NotificationMessage, IsRead)
    SELECT
        SubscriberID,
        CONCAT(N'Low balance alert. Current balance: ', CONVERT(varchar(30), Balance)),
        0
    FROM dbo.Subscribers
    WHERE SubscriberType = 'Prepaid'
      AND Balance < 50;
END;
GO

-- Run the cursor method and capture elapsed time.
DECLARE @CursorStart datetime2(7) = SYSDATETIME();
EXEC dbo.usp_CreateLowBalanceNotifications_Cursor;
DECLARE @CursorElapsedMs bigint = DATEDIFF_BIG(MICROSECOND, @CursorStart, SYSDATETIME()) / 1000;

SELECT * FROM dbo.NotificationLog ORDER BY NotificationID;
SELECT @CursorElapsedMs AS CursorElapsedMilliseconds;
GO

-- For a fair comparison, clear the notifications generated above, then run
-- the set-based method against the same subscriber data.
DELETE FROM dbo.NotificationLog;
GO

DECLARE @SetStart datetime2(7) = SYSDATETIME();
EXEC dbo.usp_CreateLowBalanceNotifications_SetBased;
DECLARE @SetElapsedMs bigint = DATEDIFF_BIG(MICROSECOND, @SetStart, SYSDATETIME()) / 1000;

SELECT * FROM dbo.NotificationLog ORDER BY NotificationID;
SELECT @SetElapsedMs AS SetBasedElapsedMilliseconds;
GO

-- Compare the measured values from the two result sets.
-- With a small sample, timings may be very close and can vary due to overhead,
-- caching and server load. Repeat with larger data for a meaningful benchmark.
