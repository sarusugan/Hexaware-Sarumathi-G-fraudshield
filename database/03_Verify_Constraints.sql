/*
FraudShield - Sprint 1, Task 5
Run after sample data has been inserted.
Each invalid insert is caught and reported; test inserts are rolled back
where applicable so the sample row counts stay unchanged.
*/
USE FraudShieldDB;
GO

PRINT 'TEST 1: UNIQUE - duplicate email should be rejected';
BEGIN TRY
    INSERT INTO dbo.Customer (FirstName, LastName, Email)
    VALUES (N'Test', N'User', N'arun@gmail.com');
    PRINT 'FAIL: Duplicate email was accepted.';
END TRY
BEGIN CATCH
    PRINT 'PASS: Duplicate email was rejected.';
    PRINT ERROR_MESSAGE();
END CATCH;
GO

PRINT 'TEST 2: CHECK - negative transaction amount should be rejected';
BEGIN TRY
    INSERT INTO dbo.[Transaction] (CardID, MerchantID, Amount, OccurredAt)
    VALUES (1, 1, -500, SYSDATETIME());
    PRINT 'FAIL: Negative amount was accepted.';
END TRY
BEGIN CATCH
    PRINT 'PASS: Negative amount was rejected.';
    PRINT ERROR_MESSAGE();
END CATCH;
GO

PRINT 'TEST 3: DEFAULT - omitted Card.Status should become Active';
BEGIN TRY
    BEGIN TRANSACTION;

    INSERT INTO dbo.Card (CustomerID, CardNumberMasked)
    VALUES (1, N'XXXX-XXXX-XXXX-9999');

    SELECT CardID, CustomerID, CardNumberMasked, Status
    FROM dbo.Card
    WHERE CardNumberMasked = N'XXXX-XXXX-XXXX-9999';

    IF EXISTS (
        SELECT 1 FROM dbo.Card
        WHERE CardNumberMasked = N'XXXX-XXXX-XXXX-9999'
          AND Status = N'Active'
    )
        PRINT 'PASS: Default status Active was applied.';
    ELSE
        PRINT 'FAIL: Expected default status was not applied.';

    ROLLBACK TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    PRINT 'FAIL: Default test could not complete.';
    PRINT ERROR_MESSAGE();
END CATCH;
GO

PRINT 'TEST 4: FOREIGN KEY - nonexistent CustomerID should be rejected';
BEGIN TRY
    INSERT INTO dbo.Card (CustomerID, CardNumberMasked)
    VALUES (99999, N'XXXX-XXXX-XXXX-8888');
    PRINT 'FAIL: Invalid foreign key was accepted.';
END TRY
BEGIN CATCH
    PRINT 'PASS: Invalid foreign key was rejected.';
    PRINT ERROR_MESSAGE();
END CATCH;
GO

PRINT 'FINAL ROW COUNTS';
SELECT N'Customer' AS TableName, COUNT(*) AS TotalRecords FROM dbo.Customer
UNION ALL SELECT N'Card', COUNT(*) FROM dbo.Card
UNION ALL SELECT N'Merchant', COUNT(*) FROM dbo.Merchant
UNION ALL SELECT N'Transaction', COUNT(*) FROM dbo.[Transaction]
UNION ALL SELECT N'FraudFlag', COUNT(*) FROM dbo.FraudFlag
UNION ALL SELECT N'RiskRule', COUNT(*) FROM dbo.RiskRule;
GO
