/*
Day 8 Set 1 - Bank Funds Transfer
SQL Server 2025 / T-SQL
SUPPORTING FILE: creates a practice database, tables and sample records.
Safe to rerun: creates objects only when absent and inserts sample rows only once.
*/
IF DB_ID(N'BankFundsTransferLab') IS NULL
    CREATE DATABASE BankFundsTransferLab;
GO
USE BankFundsTransferLab;
GO

IF OBJECT_ID(N'dbo.BankAccount', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.BankAccount
    (
        AccountID       INT           NOT NULL CONSTRAINT PK_BankAccount PRIMARY KEY,
        AccountHolder   NVARCHAR(100) NOT NULL,
        AccountStatus   VARCHAR(10)   NOT NULL,
        CurrentBalance  DECIMAL(18,2) NOT NULL,
        CONSTRAINT CK_BankAccount_Status CHECK (AccountStatus IN ('ACTIVE','BLOCKED','CLOSED')),
        CONSTRAINT CK_BankAccount_Balance CHECK (CurrentBalance >= 0)
    );
END;
GO

IF OBJECT_ID(N'dbo.BankTransaction', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.BankTransaction
    (
        TransactionID   BIGINT IDENTITY(1,1) NOT NULL CONSTRAINT PK_BankTransaction PRIMARY KEY,
        TransferRef     UNIQUEIDENTIFIER NOT NULL,
        AccountID       INT NOT NULL,
        TransactionType VARCHAR(20) NOT NULL,
        Amount          DECIMAL(18,2) NOT NULL,
        TransactionDate DATETIME2(0) NOT NULL CONSTRAINT DF_BankTransaction_Date DEFAULT SYSUTCDATETIME(),
        Description     NVARCHAR(200) NULL,
        CONSTRAINT FK_BankTransaction_Account FOREIGN KEY (AccountID)
            REFERENCES dbo.BankAccount(AccountID),
        CONSTRAINT CK_BankTransaction_Type CHECK (TransactionType IN ('TRANSFER_DEBIT','TRANSFER_CREDIT','FEE')),
        CONSTRAINT CK_BankTransaction_Amount CHECK (Amount > 0)
    );
    CREATE INDEX IX_BankTransaction_AccountDate
        ON dbo.BankTransaction(AccountID, TransactionDate, TransactionID);
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.BankAccount WHERE AccountID = 1001)
    INSERT dbo.BankAccount(AccountID, AccountHolder, AccountStatus, CurrentBalance)
    VALUES (1001, N'Ananya Rao', 'ACTIVE', 10000.00);

IF NOT EXISTS (SELECT 1 FROM dbo.BankAccount WHERE AccountID = 1002)
    INSERT dbo.BankAccount(AccountID, AccountHolder, AccountStatus, CurrentBalance)
    VALUES (1002, N'Karthik Kumar', 'ACTIVE', 5000.00);

IF NOT EXISTS (SELECT 1 FROM dbo.BankAccount WHERE AccountID = 1003)
    INSERT dbo.BankAccount(AccountID, AccountHolder, AccountStatus, CurrentBalance)
    VALUES (1003, N'Meera Iyer', 'BLOCKED', 3000.00);
GO

-- Verify the practice accounts.
SELECT AccountID, AccountHolder, AccountStatus, CurrentBalance
FROM dbo.BankAccount
ORDER BY AccountID;
GO
