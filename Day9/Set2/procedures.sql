/*
DAY 9 - SET 2 - procedures.sql
Run after 00_setup.sql.
*/
USE Day9_Insurance;
GO

-- Task 2: Renew an active policy only when it has no pending claim.
-- Illustrative premium recalculation: increase current premium by 5%.
-- The renewal date is moved forward by one year from the current renewal date.
CREATE OR ALTER PROCEDURE dbo.usp_RenewPolicy
    @PolicyID int,
    @NewPremium decimal(12,2) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    SET @NewPremium = NULL;

    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE
            @OldPremium decimal(12,2),
            @OldRenewalDate date,
            @CalculatedPremium decimal(12,2);

        SELECT
            @OldPremium = Premium,
            @OldRenewalDate = RenewalDate
        FROM dbo.Policies WITH (UPDLOCK, HOLDLOCK)
        WHERE PolicyID = @PolicyID
          AND PolicyStatus = 'Active';

        IF @OldPremium IS NULL
            THROW 51101, 'Policy does not exist or is not active.', 1;

        IF EXISTS
        (
            SELECT 1
            FROM dbo.Claims
            WHERE PolicyID = @PolicyID
              AND ClaimStatus = 'Pending'
        )
            THROW 51102, 'Policy cannot be renewed while a claim is pending.', 1;

        SET @CalculatedPremium = ROUND(@OldPremium * 1.05, 2);

        UPDATE dbo.Policies
        SET Premium = @CalculatedPremium,
            RenewalDate = DATEADD(YEAR, 1, @OldRenewalDate),
            PremiumPaid = 1
        WHERE PolicyID = @PolicyID;

        INSERT INTO dbo.RenewalAudit
            (PolicyID, OldPremium, NewPremium, OldRenewalDate, NewRenewalDate)
        VALUES
            (@PolicyID, @OldPremium, @CalculatedPremium,
             @OldRenewalDate, DATEADD(YEAR, 1, @OldRenewalDate));

        SET @NewPremium = @CalculatedPremium;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0
            ROLLBACK TRANSACTION;

        SET @NewPremium = NULL;
        THROW;
    END CATCH
END;
GO

-- Demonstration: Policy 101 has no pending claim and should renew successfully.
DECLARE @RenewedPremium decimal(12,2);
EXEC dbo.usp_RenewPolicy
    @PolicyID = 101,
    @NewPremium = @RenewedPremium OUTPUT;

SELECT @RenewedPremium AS NewPremium;
SELECT * FROM dbo.RenewalAudit WHERE PolicyID = 101;
GO

-- Demonstration of validation: Policy 102 has a Pending claim.
-- Uncomment to see the expected error; the transaction will roll back.
-- DECLARE @BlockedPremium decimal(12,2);
-- EXEC dbo.usp_RenewPolicy
--     @PolicyID = 102,
--     @NewPremium = @BlockedPremium OUTPUT;
GO
