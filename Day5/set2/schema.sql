-- DAY 5 - SET 2 - TASK 2
-- BANK BRANCH ACCOUNTS

IF DB_ID('BankAccountsDB') IS NULL
    CREATE DATABASE BankAccountsDB;
GO

USE BankAccountsDB;
GO

CREATE TABLE Customer
(
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Address VARCHAR(200) NOT NULL
);
GO

CREATE TABLE Branch
(
    BranchID INT IDENTITY(1,1) PRIMARY KEY,
    BranchName VARCHAR(100) NOT NULL UNIQUE
);
GO

CREATE TABLE RelationshipManager
(
    ManagerID INT IDENTITY(1,1) PRIMARY KEY,
    ManagerName VARCHAR(100) NOT NULL,
    BranchID INT NOT NULL,

    FOREIGN KEY (BranchID)
        REFERENCES Branch(BranchID)
        ON UPDATE CASCADE
        ON DELETE NO ACTION
);
GO

CREATE TABLE AccountType
(
    AccountTypeID INT IDENTITY(1,1) PRIMARY KEY,
    AccountTypeName VARCHAR(50) NOT NULL UNIQUE
);
GO

CREATE TABLE Account
(
    AccountID INT IDENTITY(1,1) PRIMARY KEY,
    AccountNumber VARCHAR(20) NOT NULL UNIQUE,
    CustomerID INT NOT NULL,
    AccountTypeID INT NOT NULL,
    BranchID INT NOT NULL,
    ManagerID INT NOT NULL,
    Balance DECIMAL(12,2) NOT NULL DEFAULT 0,
    OpenedDate DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),

    CONSTRAINT CHK_Savings_Balance
        CHECK (AccountTypeID <> 1 OR Balance >= 0),

    FOREIGN KEY (CustomerID)
        REFERENCES Customer(CustomerID)
        ON UPDATE CASCADE
        ON DELETE NO ACTION,

    FOREIGN KEY (AccountTypeID)
        REFERENCES AccountType(AccountTypeID)
        ON UPDATE CASCADE
        ON DELETE NO ACTION,

    FOREIGN KEY (BranchID)
        REFERENCES Branch(BranchID)
        ON UPDATE CASCADE
        ON DELETE NO ACTION,

    FOREIGN KEY (ManagerID)
        REFERENCES RelationshipManager(ManagerID)
        ON UPDATE CASCADE
        ON DELETE NO ACTION
);
GO

CREATE TABLE BankTransaction
(
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT NOT NULL,
    TransactionDetails VARCHAR(200),
    TransactionDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    TransactionType VARCHAR(20) NOT NULL,
    Amount DECIMAL(12,2) NOT NULL,

    CONSTRAINT CHK_Transaction_Amount
        CHECK (Amount >= 0),

    FOREIGN KEY (AccountID)
        REFERENCES Account(AccountID)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
GO

-- VERIFY TABLES
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';
GO