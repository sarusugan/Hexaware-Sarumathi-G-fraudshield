/*
DAY 9 - SET 3 - views.sql
Run after 00_setup.sql.
*/
USE Day9_Telecom;
GO

-- Task 1A: Prepaid subscribers only. Postpaid rows are hidden by the WHERE clause.
CREATE OR ALTER VIEW dbo.vw_prepaid_subscribers
AS
SELECT
    SubscriberID,
    SubscriberName,
    MobileNumber,
    Balance,
    ValidUntil
FROM dbo.Subscribers
WHERE SubscriberType = 'Prepaid';
GO

-- Task 1B: Recharge summary without exposing unnecessary subscriber details.
CREATE OR ALTER VIEW dbo.vw_recharge_summary
AS
SELECT
    s.SubscriberID,
    s.SubscriberName,
    COUNT(r.RechargeID) AS TotalRecharges,
    COALESCE(SUM(r.RechargeAmount), 0) AS TotalRechargeAmount,
    MAX(r.RechargeDate) AS LastRechargeDate
FROM dbo.Subscribers AS s
LEFT JOIN dbo.RechargeHistory AS r
    ON r.SubscriberID = s.SubscriberID
WHERE s.SubscriberType = 'Prepaid'
GROUP BY s.SubscriberID, s.SubscriberName;
GO

SELECT * FROM dbo.vw_prepaid_subscribers ORDER BY SubscriberID;
SELECT * FROM dbo.vw_recharge_summary ORDER BY SubscriberID;
GO
