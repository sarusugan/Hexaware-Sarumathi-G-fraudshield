/*
FraudShield - Sprint 1, Task 3
SQL Server / SSMS 22
Run this script once in a fresh SQL Server environment.
*/
IF DB_ID(N'FraudShieldDB') IS NULL
    CREATE DATABASE FraudShieldDB;
GO

USE FraudShieldDB;
GO

-- Create the six tables only if they do not already exist.

IF OBJECT_ID(N'dbo.Customer', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Customer (
        CustomerID INT IDENTITY(1,1) PRIMARY KEY,
        FirstName NVARCHAR(50),
        LastName NVARCHAR(50),
        Email NVARCHAR(100) UNIQUE
    );
END;
GO

IF OBJECT_ID(N'dbo.Card', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Card (
        CardID INT IDENTITY(1,1) PRIMARY KEY,
        CustomerID INT,
        CardNumberMasked NVARCHAR(20),
        Status NVARCHAR(20) DEFAULT N'Active',
        CONSTRAINT FK_Card_Customer
            FOREIGN KEY (CustomerID) REFERENCES dbo.Customer(CustomerID)
    );
END;
GO

IF OBJECT_ID(N'dbo.Merchant', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Merchant (
        MerchantID INT IDENTITY(1,1) PRIMARY KEY,
        MerchantName NVARCHAR(100),
        Category NVARCHAR(50)
    );
END;
GO

IF OBJECT_ID(N'dbo.Transaction', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.[Transaction] (
        TransactionID BIGINT IDENTITY(1,1) PRIMARY KEY,
        CardID INT,
        MerchantID INT,
        Amount DECIMAL(12,2) NOT NULL,
        OccurredAt DATETIME2(6) NOT NULL,
        Status NVARCHAR(20) DEFAULT N'Pending',
        CONSTRAINT FK_Transaction_Card
            FOREIGN KEY (CardID) REFERENCES dbo.Card(CardID),
        CONSTRAINT FK_Transaction_Merchant
            FOREIGN KEY (MerchantID) REFERENCES dbo.Merchant(MerchantID),
        CONSTRAINT CK_Transaction_Amount CHECK (Amount > 0)
    );
END;
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = N'IX_Transaction_CardID_OccurredAt'
      AND object_id = OBJECT_ID(N'dbo.Transaction')
)
BEGIN
    CREATE INDEX IX_Transaction_CardID_OccurredAt
    ON dbo.[Transaction](CardID, OccurredAt);
END;
GO

IF OBJECT_ID(N'dbo.FraudFlag', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.FraudFlag (
        FlagID INT IDENTITY(1,1) PRIMARY KEY,
        TransactionID BIGINT,
        RiskScore DECIMAL(5,2),
        Reason NVARCHAR(200),
        FlaggedAt DATETIME2(6),
        ReviewStatus NVARCHAR(20) DEFAULT N'Pending',
        CONSTRAINT FK_FraudFlag_Transaction
            FOREIGN KEY (TransactionID)
            REFERENCES dbo.[Transaction](TransactionID)
    );
END;
GO

IF OBJECT_ID(N'dbo.RiskRule', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.RiskRule (
        RuleID INT IDENTITY(1,1) PRIMARY KEY,
        RuleName NVARCHAR(100),
        Threshold DECIMAL(10,2),
        Active BIT DEFAULT 1
    );
END;
GO

-- Confirm table names.
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
GO
