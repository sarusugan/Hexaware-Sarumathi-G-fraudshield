
USE FraudShieldDB;
GO

-- Insert 200 sample transactions
DECLARE @i INT = 1;

WHILE @i <= 200
BEGIN
    INSERT INTO [Transaction]
    (
        CardID,
        MerchantID,
        Amount,
        OccurredAt,
        Status
    )
    VALUES
    (
        ((@i - 1) % 10) + 1,
        ((@i - 1) % 10) + 1,
        100 + (@i * 5),
        DATEADD(SECOND, -(@i * 30), GETDATE()),
        'Completed'
    );

    SET @i = @i + 1;
END;
GO

-- Verify transaction count
SELECT COUNT(*) AS TotalTransactions
FROM [Transaction];
GO
