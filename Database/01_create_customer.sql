
USE FraudShieldDB;
GO

-- 1. Customer Table
CREATE TABLE Customer
(
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Email NVARCHAR(100) UNIQUE
);
GO

-- 2. Card Table
CREATE TABLE Card
(
    CardID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    CardNumberMasked NVARCHAR(20),
    Status NVARCHAR(20) DEFAULT 'Active',

    CONSTRAINT FK_Card_Customer
    FOREIGN KEY (CustomerID)
    REFERENCES Customer(CustomerID)
);
GO

-- 3. Merchant Table
CREATE TABLE Merchant
(
    MerchantID INT IDENTITY(1,1) PRIMARY KEY,
    MerchantName NVARCHAR(100),
    Category NVARCHAR(50)
);
GO

-- 4. Transaction Table
CREATE TABLE [Transaction]
(
    TransactionID BIGINT IDENTITY(1,1) PRIMARY KEY,
    CardID INT NOT NULL,
    MerchantID INT NOT NULL,
    Amount DECIMAL(12,2) NOT NULL,
    OccurredAt DATETIME2(6) NOT NULL,
    Status NVARCHAR(20) DEFAULT 'Pending',

    CONSTRAINT FK_Transaction_Card
    FOREIGN KEY (CardID)
    REFERENCES Card(CardID),

    CONSTRAINT FK_Transaction_Merchant
    FOREIGN KEY (MerchantID)
    REFERENCES Merchant(MerchantID)
);
GO

-- Index for faster transaction lookup
CREATE INDEX IX_Transaction_CardID_OccurredAt
ON [Transaction](CardID, OccurredAt);
GO

-- 5. FraudFlag Table
CREATE TABLE FraudFlag
(
    FlagID INT IDENTITY(1,1) PRIMARY KEY,
    TransactionID BIGINT NOT NULL,
    RiskScore DECIMAL(5,2),
    Reason NVARCHAR(200),
    FlaggedAt DATETIME2(6),
    ReviewStatus NVARCHAR(20) DEFAULT 'Pending',

    CONSTRAINT FK_FraudFlag_Transaction
    FOREIGN KEY (TransactionID)
    REFERENCES [Transaction](TransactionID)
);
GO

-- 6. RiskRule Table
CREATE TABLE RiskRule
(
    RuleID INT IDENTITY(1,1) PRIMARY KEY,
    RuleName NVARCHAR(100),
    Threshold DECIMAL(10,2),
    Active BIT DEFAULT 1
);
GO

-- Verify all six tables
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
GO
