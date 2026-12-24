/*
DAY 9 - SET 2: INSURANCE PREMIUM PROCESSING
SQL Server / MSSQL
Run this file first.
The sample data and business-rule assumptions are documented in comparison_note.txt.
*/
IF DB_ID(N'Day9_Insurance') IS NULL
    CREATE DATABASE Day9_Insurance;
GO
USE Day9_Insurance;
GO

-- Drop objects in dependency order so the setup can be rerun.
DROP VIEW IF EXISTS dbo.vw_policy_due;
DROP FUNCTION IF EXISTS dbo.fn_PremiumWithNoClaimDiscount;
DROP FUNCTION IF EXISTS dbo.fn_AgentRenewalQuotes;
DROP PROCEDURE IF EXISTS dbo.usp_RenewPolicy;
DROP PROCEDURE IF EXISTS dbo.usp_LapsePolicies_Cursor;
DROP PROCEDURE IF EXISTS dbo.usp_LapsePolicies_SetBased;
GO

DROP TABLE IF EXISTS dbo.PolicyStatusAudit;
DROP TABLE IF EXISTS dbo.RenewalAudit;
DROP TABLE IF EXISTS dbo.Claims;
DROP TABLE IF EXISTS dbo.Policies;
DROP TABLE IF EXISTS dbo.Agents;
DROP TABLE IF EXISTS dbo.Customers;
GO

CREATE TABLE dbo.Customers
(
    CustomerID   int PRIMARY KEY,
    CustomerName nvarchar(100) NOT NULL,
    Email        nvarchar(200) NOT NULL,
    Phone        varchar(20) NULL,
    AddressLine  nvarchar(200) NULL
);

CREATE TABLE dbo.Agents
(
    AgentID   int PRIMARY KEY,
    AgentName nvarchar(100) NOT NULL
);

CREATE TABLE dbo.Policies
(
    PolicyID      int PRIMARY KEY,
    CustomerID    int NOT NULL,
    AgentID       int NOT NULL,
    PolicyType    varchar(40) NOT NULL,
    Premium       decimal(12,2) NOT NULL CHECK (Premium >= 0),
    RenewalDate   date NOT NULL,
    PolicyStatus  varchar(20) NOT NULL,
    PremiumPaid   bit NOT NULL CONSTRAINT DF_Policies_PremiumPaid DEFAULT (1),
    CONSTRAINT FK_Policies_Customers FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(CustomerID),
    CONSTRAINT FK_Policies_Agents FOREIGN KEY (AgentID)
        REFERENCES dbo.Agents(AgentID),
    CONSTRAINT CK_Policies_Status CHECK (PolicyStatus IN ('Active','Lapsed','Cancelled'))
);

CREATE TABLE dbo.Claims
(
    ClaimID     int PRIMARY KEY,
    PolicyID    int NOT NULL,
    ClaimStatus varchar(20) NOT NULL,
    ClaimDate   date NOT NULL,
    CONSTRAINT FK_Claims_Policies FOREIGN KEY (PolicyID)
        REFERENCES dbo.Policies(PolicyID),
    CONSTRAINT CK_Claims_Status CHECK (ClaimStatus IN ('Pending','Approved','Rejected','Closed'))
);

CREATE TABLE dbo.RenewalAudit
(
    AuditID       int IDENTITY(1,1) PRIMARY KEY,
    PolicyID      int NOT NULL,
    OldPremium    decimal(12,2) NOT NULL,
    NewPremium    decimal(12,2) NOT NULL,
    OldRenewalDate date NOT NULL,
    NewRenewalDate date NOT NULL,
    AuditDate     datetime2(0) NOT NULL CONSTRAINT DF_RenewalAudit_AuditDate DEFAULT (SYSDATETIME()),
    CONSTRAINT FK_RenewalAudit_Policies FOREIGN KEY (PolicyID)
        REFERENCES dbo.Policies(PolicyID)
);

CREATE TABLE dbo.PolicyStatusAudit
(
    StatusAuditID int IDENTITY(1,1) PRIMARY KEY,
    PolicyID      int NOT NULL,
    OldStatus     varchar(20) NOT NULL,
    NewStatus     varchar(20) NOT NULL,
    ChangedAt     datetime2(0) NOT NULL CONSTRAINT DF_PolicyStatusAudit_ChangedAt DEFAULT (SYSDATETIME()),
    ChangeNote    nvarchar(200) NOT NULL,
    CONSTRAINT FK_PolicyStatusAudit_Policies FOREIGN KEY (PolicyID)
        REFERENCES dbo.Policies(PolicyID)
);
GO

INSERT INTO dbo.Customers (CustomerID, CustomerName, Email, Phone, AddressLine)
VALUES
(1, N'Arun Kumar', N'arun@example.com', '9876543210', N'Chennai'),
(2, N'Priya Sharma', N'priya@example.com', '9876543211', N'Coimbatore'),
(3, N'Rahul Raj', N'rahul@example.com', '9876543212', N'Madurai'),
(4, N'Meena Devi', N'meena@example.com', '9876543213', N'Trichy');

INSERT INTO dbo.Agents (AgentID, AgentName)
VALUES (10, N'Kavitha'), (20, N'Prakash');

-- Policies due within 30 days, a policy due later, and an overdue unpaid policy.
INSERT INTO dbo.Policies
    (PolicyID, CustomerID, AgentID, PolicyType, Premium, RenewalDate, PolicyStatus, PremiumPaid)
VALUES
(101, 1, 10, 'Health', 12000.00, DATEADD(DAY, 10, CONVERT(date, GETDATE())), 'Active', 1),
(102, 2, 10, 'Vehicle', 8000.00, DATEADD(DAY, 20, CONVERT(date, GETDATE())), 'Active', 1),
(103, 3, 20, 'Life', 15000.00, DATEADD(DAY, 45, CONVERT(date, GETDATE())), 'Active', 1),
(104, 4, 20, 'Health', 10000.00, DATEADD(DAY, -10, CONVERT(date, GETDATE())), 'Active', 0),
(105, 1, 10, 'Vehicle', 7000.00, DATEADD(DAY, 5, CONVERT(date, GETDATE())), 'Active', 1);

INSERT INTO dbo.Claims (ClaimID, PolicyID, ClaimStatus, ClaimDate)
VALUES
(1, 101, 'Approved', DATEADD(DAY, -40, CONVERT(date, GETDATE()))),
(2, 102, 'Pending',  DATEADD(DAY, -2, CONVERT(date, GETDATE()))),
(3, 103, 'Closed',   DATEADD(DAY, -80, CONVERT(date, GETDATE()))),
(4, 104, 'Rejected', DATEADD(DAY, -20, CONVERT(date, GETDATE())));

SELECT * FROM dbo.Customers;
SELECT * FROM dbo.Agents;
SELECT * FROM dbo.Policies;
SELECT * FROM dbo.Claims;
GO
