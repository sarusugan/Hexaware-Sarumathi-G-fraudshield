/*
FraudShield - Sprint 1, Task 4
Run after 01_Create_Database_and_Tables.sql.
This script inserts the sample data only when the tables are empty.
It creates 10 rows in each table and 200 Transaction rows.
*/
USE FraudShieldDB;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Customer)
BEGIN
    INSERT INTO dbo.Customer (FirstName, LastName, Email)
    VALUES
    (N'Arun',N'Kumar',N'arun@gmail.com'),
    (N'Priya',N'Sharma',N'priya@gmail.com'),
    (N'Rahul',N'Raj',N'rahul@gmail.com'),
    (N'Divya',N'Devi',N'divya@gmail.com'),
    (N'Karthik',N'R',N'karthik@gmail.com'),
    (N'Meena',N'S',N'meena@gmail.com'),
    (N'Vijay',N'Kumar',N'vijay@gmail.com'),
    (N'Anitha',N'Rani',N'anitha@gmail.com'),
    (N'Suresh',N'Babu',N'suresh@gmail.com'),
    (N'Lakshmi',N'Devi',N'lakshmi@gmail.com');
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Card)
BEGIN
    INSERT INTO dbo.Card (CustomerID, CardNumberMasked)
    VALUES
    (1,N'XXXX-XXXX-XXXX-1001'),
    (2,N'XXXX-XXXX-XXXX-1002'),
    (3,N'XXXX-XXXX-XXXX-1003'),
    (4,N'XXXX-XXXX-XXXX-1004'),
    (5,N'XXXX-XXXX-XXXX-1005'),
    (6,N'XXXX-XXXX-XXXX-1006'),
    (7,N'XXXX-XXXX-XXXX-1007'),
    (8,N'XXXX-XXXX-XXXX-1008'),
    (9,N'XXXX-XXXX-XXXX-1009'),
    (10,N'XXXX-XXXX-XXXX-1010');
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Merchant)
BEGIN
    INSERT INTO dbo.Merchant (MerchantName, Category)
    VALUES
    (N'Amazon',N'Shopping'),
    (N'Flipkart',N'Shopping'),
    (N'Walmart',N'Retail'),
    (N'Reliance Digital',N'Electronics'),
    (N'BigBasket',N'Grocery'),
    (N'Swiggy',N'Food'),
    (N'Zomato',N'Food'),
    (N'Uber',N'Transport'),
    (N'Netflix',N'Entertainment'),
    (N'Myntra',N'Fashion');
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.[Transaction])
BEGIN
    ;WITH Numbers AS (
        SELECT TOP (200)
            ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS N
        FROM sys.all_objects AS a
        CROSS JOIN sys.all_objects AS b
    ),
    CardList AS (
        SELECT CardID, ROW_NUMBER() OVER (ORDER BY CardID) AS RN
        FROM dbo.Card
    ),
    MerchantList AS (
        SELECT MerchantID, ROW_NUMBER() OVER (ORDER BY MerchantID) AS RN
        FROM dbo.Merchant
    )
    INSERT INTO dbo.[Transaction] (CardID, MerchantID, Amount, OccurredAt)
    SELECT
        C.CardID,
        M.MerchantID,
        CAST(100 + N.N * 25.50 AS DECIMAL(12,2)),
        DATEADD(MINUTE, CONVERT(INT,N.N), CONVERT(DATETIME2(6),'2026-01-01'))
    FROM Numbers AS N
    JOIN CardList AS C ON C.RN = ((N.N - 1) % 10) + 1
    JOIN MerchantList AS M ON M.RN = ((N.N - 1) % 10) + 1;
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.FraudFlag)
BEGIN
    INSERT INTO dbo.FraudFlag
        (TransactionID, RiskScore, Reason, FlaggedAt)
    SELECT TOP (10)
        TransactionID,
        CASE WHEN TransactionID % 2 = 0 THEN 85.50 ELSE 72.00 END,
        CASE WHEN TransactionID % 2 = 0
             THEN N'Unusual transaction amount'
             ELSE N'Suspicious transaction pattern' END,
        DATEADD(MINUTE, 10, OccurredAt)
    FROM dbo.[Transaction]
    ORDER BY TransactionID;
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.RiskRule)
BEGIN
    INSERT INTO dbo.RiskRule (RuleName, Threshold)
    VALUES
    (N'High Transaction Amount',50000),
    (N'Multiple Transactions',5),
    (N'Unusual Location',70),
    (N'International Transaction',80),
    (N'Rapid Transactions',60),
    (N'New Merchant Risk',65),
    (N'Suspicious Card Usage',75),
    (N'Large Online Purchase',85),
    (N'Repeated Failed Attempts',50),
    (N'Unusual Spending Pattern',90);
END;
GO

-- Row-count verification
SELECT N'Customer' AS TableName, COUNT(*) AS TotalRecords FROM dbo.Customer
UNION ALL SELECT N'Card', COUNT(*) FROM dbo.Card
UNION ALL SELECT N'Merchant', COUNT(*) FROM dbo.Merchant
UNION ALL SELECT N'Transaction', COUNT(*) FROM dbo.[Transaction]
UNION ALL SELECT N'FraudFlag', COUNT(*) FROM dbo.FraudFlag
UNION ALL SELECT N'RiskRule', COUNT(*) FROM dbo.RiskRule;
GO
USE FraudShieldDB;
GO

SELECT * FROM Customer;
SELECT * FROM Card;
SELECT * FROM Merchant;
SELECT * FROM [Transaction];
SELECT * FROM FraudFlag;
SELECT * FROM RiskRule;
GO