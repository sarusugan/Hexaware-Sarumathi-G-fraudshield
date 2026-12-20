USE InsuranceDB;

-- QUERY 1: POLICIES EXPIRING IN THE NEXT 30 DAYS

SELECT
    PolicyNumber,
    ExpiryDate,
    DATEDIFF(ExpiryDate, '2026-12-20') AS DaysRemaining
FROM Policies
WHERE ExpiryDate BETWEEN '2026-12-20'
                     AND DATE_ADD('2026-12-20', INTERVAL 30 DAY)
  AND PolicyStatus = 'Active'
ORDER BY ExpiryDate;
USE InsuranceDB;

SELECT
    PR.ProductName,
    ROUND(SUM(P.Premium), 2) AS TotalPremium
FROM Policies P
JOIN Products PR ON P.ProductID = PR.ProductID
WHERE P.PolicyStatus = 'Active'
GROUP BY PR.ProductID, PR.ProductName
ORDER BY TotalPremium DESC;
SELECT
    PR.ProductName,
    ROUND(SUM(P.Premium), 2) AS TotalPremium
FROM Policies P
JOIN Products PR ON P.ProductID = PR.ProductID
WHERE P.PolicyStatus = 'Active'
GROUP BY PR.ProductID, PR.ProductName
ORDER BY TotalPremium DESC;
SELECT
    C.CustomerID,
    C.CustomerName,
    COUNT(P.PolicyID) AS ActivePolicyCount
FROM Customers C
JOIN Policies P ON C.CustomerID = P.CustomerID
WHERE P.PolicyStatus = 'Active'
GROUP BY C.CustomerID, C.CustomerName
HAVING COUNT(P.PolicyID) > 1;
SELECT
    PR.ProductName,
    COALESCE(CR.TotalClaims, 0) AS TotalClaims,
    PRM.TotalPremium,
    ROUND(
        COALESCE(CR.TotalClaims, 0) * 100 /
        NULLIF(PRM.TotalPremium, 0), 2
    ) AS ClaimRatioPercentage
FROM Products PR
JOIN (
    SELECT ProductID, SUM(Premium) AS TotalPremium
    FROM Policies
    GROUP BY ProductID
) PRM ON PR.ProductID = PRM.ProductID
LEFT JOIN (
    SELECT P.ProductID, SUM(C.ClaimAmount) AS TotalClaims
    FROM Policies P
    JOIN Claims C ON P.PolicyID = C.PolicyID
    GROUP BY P.ProductID
) CR ON PR.ProductID = CR.ProductID;
SELECT
    P.PolicyNumber,
    P.Premium,
    PR.ProductName
FROM Policies P
JOIN Products PR ON P.ProductID = PR.ProductID
LEFT JOIN Claims C ON P.PolicyID = C.PolicyID
WHERE C.ClaimID IS NULL;
SELECT
    CASE
        WHEN TIMESTAMPDIFF(YEAR, C.DateOfBirth, '2026-12-20') < 30
            THEN 'Below 30'
        WHEN TIMESTAMPDIFF(YEAR, C.DateOfBirth, '2026-12-20') < 45
            THEN '30-44'
        WHEN TIMESTAMPDIFF(YEAR, C.DateOfBirth, '2026-12-20') < 60
            THEN '45-59'
        ELSE '60 and above'
    END AS AgeBand,
    ROUND(AVG(P.Premium), 2) AS AveragePremium
FROM Customers C
JOIN Policies P ON C.CustomerID = P.CustomerID
GROUP BY AgeBand
ORDER BY AgeBand;
SELECT
    DATE_FORMAT(StartDate, '%Y-%m') AS PolicyMonth,
    COUNT(*) AS NewPolicies
FROM Policies
GROUP BY DATE_FORMAT(StartDate, '%Y-%m')
ORDER BY PolicyMonth;
SELECT
    A.AgentID,
    A.AgentName,
    ROUND(SUM(P.Premium), 2) AS TotalPremium
FROM Agents A
JOIN Policies P ON A.AgentID = P.AgentID
GROUP BY A.AgentID, A.AgentName
ORDER BY TotalPremium DESC
LIMIT 5;