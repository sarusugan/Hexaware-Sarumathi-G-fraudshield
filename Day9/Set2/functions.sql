/*
DAY 9 - SET 2 - functions.sql
Run after 00_setup.sql.
*/
USE Day9_Insurance;
GO

-- Task 3A: Scalar function.
-- Returns a 10% discount when the policy has no pending or approved claim.
-- Otherwise returns the full premium. This is an illustrative business rule.
CREATE OR ALTER FUNCTION dbo.fn_PremiumWithNoClaimDiscount
(
    @PolicyID int
)
RETURNS decimal(12,2)
AS
BEGIN
    DECLARE @Premium decimal(12,2);

    SELECT @Premium = Premium
    FROM dbo.Policies
    WHERE PolicyID = @PolicyID;

    IF @Premium IS NULL
        RETURN NULL;

    IF EXISTS
    (
        SELECT 1
        FROM dbo.Claims
        WHERE PolicyID = @PolicyID
          AND ClaimStatus IN ('Pending','Approved')
    )
        RETURN @Premium;

    RETURN CONVERT(decimal(12,2), ROUND(@Premium * 0.90, 2));
END;
GO

-- Task 3B: Inline table-valued function returning renewal quotes for an agent.
CREATE OR ALTER FUNCTION dbo.fn_AgentRenewalQuotes
(
    @AgentID int
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        p.PolicyID,
        p.AgentID,
        a.AgentName,
        c.CustomerID,
        c.CustomerName,
        p.PolicyType,
        p.Premium AS CurrentPremium,
        CONVERT(decimal(12,2), ROUND(p.Premium * 1.05, 2)) AS RenewalQuote,
        p.RenewalDate
    FROM dbo.Policies AS p
    INNER JOIN dbo.Agents AS a ON a.AgentID = p.AgentID
    INNER JOIN dbo.Customers AS c ON c.CustomerID = p.CustomerID
    WHERE p.AgentID = @AgentID
      AND p.PolicyStatus = 'Active'
      AND NOT EXISTS
      (
          SELECT 1
          FROM dbo.Claims AS cl
          WHERE cl.PolicyID = p.PolicyID
            AND cl.ClaimStatus = 'Pending'
      )
);
GO

-- Function demonstrations:
SELECT
    PolicyID,
    Premium,
    dbo.fn_PremiumWithNoClaimDiscount(PolicyID) AS PremiumAfterNoClaimDiscount
FROM dbo.Policies
ORDER BY PolicyID;

SELECT * FROM dbo.fn_AgentRenewalQuotes(10);
GO

-- Comparison:
-- Scalar function returns one value for a policy.
-- Inline table-valued function returns a table of renewal quotes for an agent.
-- usp_RenewPolicy performs a data-changing operation inside a transaction and
-- writes an audit record; functions are used to calculate/return values.
