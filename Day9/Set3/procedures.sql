/*
DAY 9 - SET 3 - procedures.sql
Run after 00_setup.sql.
*/
USE Day9_Telecom;
GO

-- Task 2: Validate subscriber, amount and active plan; update balance and validity;
-- insert recharge history in one transaction; return new balance as OUTPUT.
CREATE OR ALTER PROCEDURE dbo.usp_Recharge
    @SubscriberID int,
    @PlanID int,
    @Amount decimal(10,2),
    @NewBalance decimal(12,2) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    SET @NewBalance = NULL;

    BEGIN TRY
        IF @Amount <= 0
            THROW 51201, 'Recharge amount must be greater than zero.', 1;

        BEGIN TRANSACTION;

        DECLARE
            @SubscriberType varchar(10),
            @PlanAmount decimal(10,2),
            @ValidityDays int,
            @CurrentBalance decimal(12,2),
            @CurrentValidUntil date,
            @UpdatedValidUntil date;

        SELECT
            @SubscriberType = SubscriberType,
            @CurrentBalance = Balance,
            @CurrentValidUntil = ValidUntil
        FROM dbo.Subscribers WITH (UPDLOCK, HOLDLOCK)
        WHERE SubscriberID = @SubscriberID;

        IF @SubscriberType IS NULL
            THROW 51202, 'Subscriber does not exist.', 1;

        IF @SubscriberType <> 'Prepaid'
            THROW 51203, 'Recharge is allowed only for prepaid subscribers.', 1;

        SELECT
            @PlanAmount = PlanAmount,
            @ValidityDays = ValidityDays
        FROM dbo.RechargePlans
        WHERE PlanID = @PlanID
          AND IsActive = 1;

        IF @PlanAmount IS NULL
            THROW 51204, 'Recharge plan does not exist or is inactive.', 1;

        IF @Amount <> @PlanAmount
            THROW 51205, 'Recharge amount must match the selected plan amount.', 1;

        SET @UpdatedValidUntil =
            DATEADD(DAY, @ValidityDays,
                CASE
                    WHEN @CurrentValidUntil IS NOT NULL
                     AND @CurrentValidUntil >= CONVERT(date, GETDATE())
                        THEN @CurrentValidUntil
                    ELSE CONVERT(date, GETDATE())
                END);

        SET @NewBalance = @CurrentBalance + @Amount;

        UPDATE dbo.Subscribers
        SET Balance = @NewBalance,
            ValidUntil = @UpdatedValidUntil
        WHERE SubscriberID = @SubscriberID;

        INSERT INTO dbo.RechargeHistory
            (SubscriberID, PlanID, RechargeAmount, NewBalance, NewValidUntil)
        VALUES
            (@SubscriberID, @PlanID, @Amount, @NewBalance, @UpdatedValidUntil);

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;

        SET @NewBalance = NULL;
        THROW;
    END CATCH
END;
GO

-- Successful demonstration: prepaid subscriber 1 buys active plan 1 for 49.
DECLARE @BalanceAfterRecharge decimal(12,2);
EXEC dbo.usp_Recharge
    @SubscriberID = 1,
    @PlanID = 1,
    @Amount = 49.00,
    @NewBalance = @BalanceAfterRecharge OUTPUT;

SELECT @BalanceAfterRecharge AS NewBalance;
SELECT * FROM dbo.Subscribers WHERE SubscriberID = 1;
SELECT TOP (1) * FROM dbo.RechargeHistory
WHERE SubscriberID = 1
ORDER BY RechargeID DESC;
GO

-- Validation demonstrations (uncomment and run separately to see expected errors):
-- DECLARE @B decimal(12,2);
-- EXEC dbo.usp_Recharge @SubscriberID=1, @PlanID=1, @Amount=-10, @NewBalance=@B OUTPUT;
-- EXEC dbo.usp_Recharge @SubscriberID=4, @PlanID=1, @Amount=49, @NewBalance=@B OUTPUT; -- postpaid blocked
-- EXEC dbo.usp_Recharge @SubscriberID=1, @PlanID=4, @Amount=10, @NewBalance=@B OUTPUT; -- inactive plan blocked
GO
