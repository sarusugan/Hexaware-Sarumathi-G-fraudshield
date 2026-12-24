/*
DAY 9 - SET 3 - functions.sql
Run after 00_setup.sql.
*/
USE Day9_Telecom;
GO

-- Task 3A: Scalar function returning the number of days until validity expires.
-- Returns NULL when subscriber or ValidUntil is NULL; returns 0 for expired validity.
CREATE OR ALTER FUNCTION dbo.fn_ValidityDaysLeft
(
    @SubscriberID int
)
RETURNS int
AS
BEGIN
    DECLARE @ValidUntil date;

    SELECT @ValidUntil = ValidUntil
    FROM dbo.Subscribers
    WHERE SubscriberID = @SubscriberID;

    IF @ValidUntil IS NULL
        RETURN NULL;

    DECLARE @Days int = DATEDIFF(DAY, CONVERT(date, GETDATE()), @ValidUntil);

    IF @Days < 0
        SET @Days = 0;

    RETURN @Days;
END;
GO

-- Task 3B: Inline table-valued function returning a subscriber's last five recharges.
CREATE OR ALTER FUNCTION dbo.fn_LastFiveRecharges
(
    @SubscriberID int
)
RETURNS TABLE
AS
RETURN
(
    SELECT TOP (5)
        r.RechargeID,
        r.SubscriberID,
        p.PlanName,
        r.RechargeAmount,
        r.RechargeDate,
        r.NewBalance,
        r.NewValidUntil
    FROM dbo.RechargeHistory AS r
    INNER JOIN dbo.RechargePlans AS p
        ON p.PlanID = r.PlanID
    WHERE r.SubscriberID = @SubscriberID
    ORDER BY r.RechargeDate DESC, r.RechargeID DESC
);
GO

SELECT
    SubscriberID,
    SubscriberName,
    ValidUntil,
    dbo.fn_ValidityDaysLeft(SubscriberID) AS ValidityDaysLeft
FROM dbo.Subscribers
ORDER BY SubscriberID;

SELECT * FROM dbo.fn_LastFiveRecharges(1);
GO
