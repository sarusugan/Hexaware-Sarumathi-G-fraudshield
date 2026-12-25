
-- DAY 6 - SET 2
-- EIGHT INSURANCE REPORTS
-- REPORTING DATE: 20 DECEMBER 2026

USE InsuranceDB;
GO

DECLARE @ReportDate DATE = '2026-12-20';

-- QUERY 1: POLICIES EXPIRING IN THE NEXT 30 DAYS

SELECT
    PolicyNumber,
    ExpiryDate,
    DATEDIFF(DAY, @ReportDate, ExpiryDate) AS DaysRemaining
FROM dbo.Policies
WHERE PolicyStatus = 'Active'
  AND ExpiryDate >= @ReportDate
  AND ExpiryDate < DATEADD(DAY, 31, @ReportDate)
ORDER BY ExpiryDate;
GO


-- QUERY 2: PREMIUM COLLECTED PER PRODUCT
-- Only Active policies are included.

SELECT
    PR.ProductName,
    SUM(P.Premium) AS TotalPremium
FROM dbo.Policies AS P
INNER JOIN dbo.Products AS PR
    ON P.ProductID = PR.ProductID
WHERE P.PolicyStatus = 'Active'
GROUP BY PR.ProductName
ORDER BY TotalPremium DESC;
GO


-- QUERY 3: CUSTOMERS WITH MORE THAN ONE ACTIVE POLICY

SELECT
    C.CustomerID,
    C.CustomerName,
    COUNT(P.PolicyID) AS ActivePolicyCount
FROM dbo.Customers AS C
INNER JOIN dbo.Policies AS P
    ON C.CustomerID = P.CustomerID
WHERE P.PolicyStatus = 'Active'
GROUP BY
    C.CustomerID,
    C.CustomerName
HAVING COUNT(P.PolicyID) > 1
ORDER BY ActivePolicyCount DESC;
GO


-- QUERY 4: CLAIM RATIO PER PRODUCT
-- Separate aggregates prevent premium duplication.

WITH PremiumByProduct AS
(
    SELECT
        ProductID,
        SUM(Premium) AS TotalPremium
    FROM dbo.Policies
    GROUP BY ProductID
),
ClaimsByProduct AS
(
    SELECT
        P.ProductID,
        SUM(C.ClaimAmount) AS TotalClaims
    FROM dbo.Policies AS P
    INNER JOIN dbo.Claims AS C
        ON P.PolicyID = C.PolicyID
    GROUP BY P.ProductID
)
SELECT
    PR.ProductName,
    ISNULL(C.TotalClaims, 0) AS TotalClaims,
    PB.TotalPremium,
    ROUND(
        ISNULL(C.TotalClaims, 0) * 100.0
        / NULLIF(PB.TotalPremium, 0),
        2
    ) AS ClaimRatioPercentage
FROM PremiumByProduct AS PB
INNER JOIN dbo.Products AS PR
    ON PB.ProductID = PR.ProductID
LEFT JOIN ClaimsByProduct AS C
    ON PB.ProductID = C.ProductID
ORDER BY PR.ProductName;
GO


-- QUERY 5: POLICIES WITHOUT CLAIMS

SELECT
    P.PolicyNumber,
    P.Premium,
    PR.ProductName
FROM dbo.Policies AS P
INNER JOIN dbo.Products AS PR
    ON P.ProductID = PR.ProductID
LEFT JOIN dbo.Claims AS C
    ON P.PolicyID = C.PolicyID
WHERE C.ClaimID IS NULL
ORDER BY P.PolicyNumber;
GO


-- QUERY 6: AVERAGE PREMIUM BY CUSTOMER AGE BAND
-- Age is calculated as at 20 December 2026.
-- All policy statuses are included.

DECLARE @ReportDate DATE = '2026-12-20';

WITH PolicyAge AS
(
    SELECT
        P.Premium,
        CASE
            WHEN DATEDIFF(YEAR, C.DateOfBirth, @ReportDate)
                 - CASE
                     WHEN DATEADD(
                         YEAR,
                         DATEDIFF(YEAR, C.DateOfBirth, @ReportDate),
                         C.DateOfBirth
                     ) > @ReportDate
                     THEN 1 ELSE 0
                   END BETWEEN 30 AND 44
                THEN '30-44'

            WHEN DATEDIFF(YEAR, C.DateOfBirth, @ReportDate)
                 - CASE
                     WHEN DATEADD(
                         YEAR,
                         DATEDIFF(YEAR, C.DateOfBirth, @ReportDate),
                         C.DateOfBirth
                     ) > @ReportDate
                     THEN 1 ELSE 0
                   END BETWEEN 45 AND 59
                THEN '45-59'

            ELSE 'Other'
        END AS AgeBand
    FROM dbo.Policies AS P
    INNER JOIN dbo.Customers AS C
        ON P.CustomerID = C.CustomerID
)
SELECT
    AgeBand,
    ROUND(AVG(Premium), 2) AS AveragePremium
FROM PolicyAge
GROUP BY AgeBand
ORDER BY AgeBand;
GO


-- QUERY 7: MONTHLY NEW POLICIES

SELECT
    CONVERT(CHAR(7), StartDate, 126) AS PolicyMonth,
    COUNT(*) AS NewPolicies
FROM dbo.Policies
GROUP BY CONVERT(CHAR(7), StartDate, 126)
ORDER BY PolicyMonth;
GO


-- QUERY 8: TOP FIVE AGENTS BY PREMIUM
-- All policy statuses are included.

SELECT TOP (5)
    A.AgentID,
    A.AgentName,
    SUM(P.Premium) AS TotalPremium
FROM dbo.Agents AS A
INNER JOIN dbo.Policies AS P
    ON A.AgentID = P.AgentID
GROUP BY
    A.AgentID,
    A.AgentName
ORDER BY
    TotalPremium DESC,
    A.AgentID;
GO
