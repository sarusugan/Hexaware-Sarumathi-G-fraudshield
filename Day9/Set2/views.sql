/*
DAY 9 - SET 2 - views.sql
Run after 00_setup.sql.
*/
USE Day9_Insurance;
GO

-- Task 1: Policies due from today through the next 30 days.
-- Deliberately excludes phone, address and other unnecessary sensitive details.
CREATE OR ALTER VIEW dbo.vw_policy_due
AS
SELECT
    p.PolicyID,
    c.CustomerID,
    c.CustomerName,
    c.Email,
    p.PolicyType,
    p.Premium,
    p.RenewalDate,
    p.PolicyStatus
FROM dbo.Policies AS p
INNER JOIN dbo.Customers AS c
    ON c.CustomerID = p.CustomerID
WHERE p.PolicyStatus = 'Active'
  AND p.RenewalDate >= CONVERT(date, GETDATE())
  AND p.RenewalDate <= DATEADD(DAY, 30, CONVERT(date, GETDATE()));
GO

SELECT * FROM dbo.vw_policy_due ORDER BY RenewalDate;
GO
