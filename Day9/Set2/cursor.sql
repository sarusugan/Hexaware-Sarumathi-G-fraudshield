/*
DAY 9 - SET 2 - cursor.sql
Run after 00_setup.sql.
*/
USE Day9_Insurance;
GO

-- Task 4A: Cursor version.
-- Policies with a past renewal date and unpaid premium are marked Lapsed.
CREATE OR ALTER PROCEDURE dbo.usp_LapsePolicies_Cursor
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE
        @PolicyID int,
        @OldStatus varchar(20);

    DECLARE policy_cursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT PolicyID, PolicyStatus
        FROM dbo.Policies
        WHERE RenewalDate < CONVERT(date, GETDATE())
          AND PremiumPaid = 0
          AND PolicyStatus = 'Active';

    OPEN policy_cursor;
    FETCH NEXT FROM policy_cursor INTO @PolicyID, @OldStatus;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        UPDATE dbo.Policies
        SET PolicyStatus = 'Lapsed'
        WHERE PolicyID = @PolicyID;

        INSERT INTO dbo.PolicyStatusAudit
            (PolicyID, OldStatus, NewStatus, ChangeNote)
        VALUES
            (@PolicyID, @OldStatus, 'Lapsed', N'Premium unpaid after renewal date.');

        FETCH NEXT FROM policy_cursor INTO @PolicyID, @OldStatus;
    END;

    CLOSE policy_cursor;
    DEALLOCATE policy_cursor;
END;
GO

-- Task 4B: Set-based version.
CREATE OR ALTER PROCEDURE dbo.usp_LapsePolicies_SetBased
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @ChangedPolicies TABLE
    (
        PolicyID int,
        OldStatus varchar(20),
        NewStatus varchar(20)
    );

    UPDATE dbo.Policies
    SET PolicyStatus = 'Lapsed'
    OUTPUT
        inserted.PolicyID,
        deleted.PolicyStatus,
        inserted.PolicyStatus
    INTO @ChangedPolicies (PolicyID, OldStatus, NewStatus)
    WHERE RenewalDate < CONVERT(date, GETDATE())
      AND PremiumPaid = 0
      AND PolicyStatus = 'Active';

    INSERT INTO dbo.PolicyStatusAudit
        (PolicyID, OldStatus, NewStatus, ChangeNote)
    SELECT
        PolicyID,
        OldStatus,
        NewStatus,
        N'Premium unpaid after renewal date.'
    FROM @ChangedPolicies;
END;
GO

-- Run ONE approach at a time for comparison.
EXEC dbo.usp_LapsePolicies_Cursor;
SELECT * FROM dbo.Policies ORDER BY PolicyID;
SELECT * FROM dbo.PolicyStatusAudit ORDER BY StatusAuditID;
GO

-- To test the set-based method from the original sample state, reset Policy 104
-- and clear its audit rows, then run the set-based procedure:
-- DELETE FROM dbo.PolicyStatusAudit WHERE PolicyID = 104;
-- UPDATE dbo.Policies SET PolicyStatus = 'Active' WHERE PolicyID = 104;
-- EXEC dbo.usp_LapsePolicies_SetBased;
-- SELECT * FROM dbo.Policies ORDER BY PolicyID;
-- SELECT * FROM dbo.PolicyStatusAudit ORDER BY StatusAuditID;
GO

-- Cursor versus set-based:
-- Cursor processes one policy at a time and incurs cursor/fetch overhead.
-- Set-based UPDATE changes all qualifying policies in one statement and uses
-- OUTPUT to capture old/new status for audit. For this uniform update, set-based
-- processing is normally preferred. Measure both on the same data to report
-- actual elapsed time; do not invent a timing result.
