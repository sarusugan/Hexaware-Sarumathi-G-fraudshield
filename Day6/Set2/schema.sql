-- DAY 6 - SET 2
-- INSURANCE POLICY REPORTING
-- SQL SERVER 2025

IF DB_ID('InsuranceDB') IS NULL
BEGIN
    CREATE DATABASE InsuranceDB;
END;
GO

USE InsuranceDB;
GO

-- 1. CUSTOMERS TABLE
CREATE TABLE dbo.Customers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    DateOfBirth DATE NOT NULL,
    City VARCHAR(50) NOT NULL
);
GO

-- 2. AGENTS TABLE
CREATE TABLE dbo.Agents
(
    AgentID INT PRIMARY KEY,
    AgentName VARCHAR(100) NOT NULL
);
GO

-- 3. PRODUCTS TABLE
CREATE TABLE dbo.Products
(
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL UNIQUE
);
GO

-- 4. POLICIES TABLE
CREATE TABLE dbo.Policies
(
    PolicyID INT PRIMARY KEY,
    PolicyNumber VARCHAR(20) NOT NULL UNIQUE,
    CustomerID INT NOT NULL,
    ProductID INT NOT NULL,
    AgentID INT NOT NULL,
    StartDate DATE NOT NULL,
    ExpiryDate DATE NOT NULL,
    Premium DECIMAL(12,2) NOT NULL,
    PolicyStatus VARCHAR(20) NOT NULL,

    CONSTRAINT CK_Policies_Premium
        CHECK (Premium >= 0),

    CONSTRAINT CK_Policies_Dates
        CHECK (ExpiryDate >= StartDate),

    CONSTRAINT CK_Policies_Status
        CHECK (PolicyStatus IN
            ('Active', 'Expired', 'Cancelled')),

    CONSTRAINT FK_Policies_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(CustomerID),

    CONSTRAINT FK_Policies_Products
        FOREIGN KEY (ProductID)
        REFERENCES dbo.Products(ProductID),

    CONSTRAINT FK_Policies_Agents
        FOREIGN KEY (AgentID)
        REFERENCES dbo.Agents(AgentID)
);
GO

-- 5. CLAIMS TABLE
CREATE TABLE dbo.Claims
(
    ClaimID INT PRIMARY KEY,
    PolicyID INT NOT NULL,
    ClaimDate DATE NOT NULL,
    SettlementDate DATE NULL,
    ClaimAmount DECIMAL(12,2) NOT NULL,
    ClaimStatus VARCHAR(30) NOT NULL,
    DamageCategory VARCHAR(50) NOT NULL,

    CONSTRAINT CK_Claims_Amount
        CHECK (ClaimAmount >= 0),

    CONSTRAINT CK_Claims_Status
        CHECK (ClaimStatus IN
            ('Settled', 'Pending', 'Under Review')),

    CONSTRAINT FK_Claims_Policies
        FOREIGN KEY (PolicyID)
        REFERENCES dbo.Policies(PolicyID)
);
GO

-- VERIFY TABLES
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
GO