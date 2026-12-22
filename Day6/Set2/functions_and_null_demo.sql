-- DAY 6 - SET 2
-- SQL FUNCTIONS AND NULL DEMONSTRATION

USE InsuranceDB;
GO

DECLARE @ReportDate DATE = '2026-12-20';

-- 1. DATEADD: Calculate a date 30 days from report date.
SELECT
    @ReportDate AS ReportDate,
    DATEADD(DAY, 30, @ReportDate) AS DateAfter30Days;
GO

-- 2. DATEDIFF: Calculate policy duration in days.
SELECT
    PolicyNumber,
    StartDate,
    ExpiryDate,
    DATEDIFF(DAY, StartDate, ExpiryDate) AS PolicyDurationDays
FROM dbo.Policies;
GO

-- 3. CASE: Create expiry labels.
SELECT
    PolicyNumber,
    ExpiryDate,
    CASE
        WHEN ExpiryDate < '2026-12-20' THEN 'Already Expired'
        WHEN ExpiryDate <= '2027-01-19' THEN 'Expiring Soon'
        ELSE 'Valid'
    END AS ExpiryLabel
FROM dbo.Policies;
GO

-- 4. STRING FUNCTIONS: UPPER, CONCAT and RIGHT.
SELECT
    UPPER(PolicyStatus) AS StatusUpper,
    CONCAT(
        'Policy ending ',
        RIGHT(PolicyNumber, 4)
    ) AS MaskedPolicyLabel,
    CONCAT(
        LEFT(PolicyNumber, 4),
        '****',
        RIGHT(PolicyNumber, 4)
    ) AS MaskedPolicyNumber
FROM dbo.Policies;
GO

-- 5. ROUND: Calculate and round average premium.
SELECT
    ProductID,
    ROUND(AVG(Premium), 2) AS AveragePremium
FROM dbo.Policies
GROUP BY ProductID;
GO

-- 6. WHERE VS HAVING

-- WHERE filters individual rows before grouping.
SELECT
    PolicyStatus,
    COUNT(*) AS PolicyCount
FROM dbo.Policies
WHERE PolicyStatus = 'Active'
GROUP BY PolicyStatus;
GO

-- HAVING filters grouped results after grouping.
SELECT
    CustomerID,
    COUNT(*) AS ActivePolicyCount
FROM dbo.Policies
WHERE PolicyStatus = 'Active'
GROUP BY CustomerID
HAVING COUNT(*) > 1;
GO

-- 7. NULL BEHAVIOUR IN CLAIMS

SELECT
    COUNT(*) AS TotalClaims,
    COUNT(SettlementDate) AS ClaimsWithSettlementDate,
    COUNT(*) - COUNT(SettlementDate) AS ClaimsWithoutSettlementDate,
    AVG(
        CAST(DATEDIFF(DAY, ClaimDate, SettlementDate) AS DECIMAL(10,2))
    ) AS AverageSettlementDays
FROM dbo.Claims;
GO

-- 8. DISPLAY CLAIMS WITH NULL SETTLEMENT DATES

SELECT
    ClaimID,
    PolicyID,
    ClaimDate,
    SettlementDate,
    ClaimAmount,
    ClaimStatus
FROM dbo.Claims
ORDER BY ClaimID;
GO