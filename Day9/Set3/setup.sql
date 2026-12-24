/*
DAY 9 - SET 3: TELECOM LOW-BALANCE FOLLOW-UP
Microsoft SQL Server (MSSQL)
Run this file first.
*/
IF DB_ID(N'Day9_Telecom') IS NULL
    CREATE DATABASE Day9_Telecom;
GO
USE Day9_Telecom;
GO

DROP VIEW IF EXISTS dbo.vw_prepaid_subscribers;
DROP VIEW IF EXISTS dbo.vw_recharge_summary;
DROP FUNCTION IF EXISTS dbo.fn_ValidityDaysLeft;
DROP FUNCTION IF EXISTS dbo.fn_LastFiveRecharges;
DROP PROCEDURE IF EXISTS dbo.usp_Recharge;
DROP PROCEDURE IF EXISTS dbo.usp_CreateLowBalanceNotifications_Cursor;
DROP PROCEDURE IF EXISTS dbo.usp_CreateLowBalanceNotifications_SetBased;
GO

DROP TABLE IF EXISTS dbo.NotificationLog;
DROP TABLE IF EXISTS dbo.RechargeHistory;
DROP TABLE IF EXISTS dbo.Subscribers;
DROP TABLE IF EXISTS dbo.RechargePlans;
GO

CREATE TABLE dbo.RechargePlans
(
    PlanID int PRIMARY KEY,
    PlanName nvarchar(80) NOT NULL,
    PlanAmount decimal(10,2) NOT NULL CHECK (PlanAmount > 0),
    ValidityDays int NOT NULL CHECK (ValidityDays > 0),
    IsActive bit NOT NULL CONSTRAINT DF_RechargePlans_IsActive DEFAULT (1)
);

CREATE TABLE dbo.Subscribers
(
    SubscriberID int PRIMARY KEY,
    SubscriberName nvarchar(100) NOT NULL,
    MobileNumber varchar(15) NOT NULL UNIQUE,
    SubscriberType varchar(10) NOT NULL,
    Balance decimal(12,2) NOT NULL CONSTRAINT DF_Subscribers_Balance DEFAULT (0),
    ValidUntil date NULL,
    CONSTRAINT CK_Subscribers_Type CHECK (SubscriberType IN ('Prepaid','Postpaid')),
    CONSTRAINT CK_Subscribers_Balance CHECK (Balance >= 0)
);

CREATE TABLE dbo.RechargeHistory
(
    RechargeID int IDENTITY(1,1) PRIMARY KEY,
    SubscriberID int NOT NULL,
    PlanID int NOT NULL,
    RechargeAmount decimal(10,2) NOT NULL CHECK (RechargeAmount > 0),
    RechargeDate datetime2(0) NOT NULL CONSTRAINT DF_RechargeHistory_Date DEFAULT (SYSDATETIME()),
    NewBalance decimal(12,2) NOT NULL,
    NewValidUntil date NOT NULL,
    CONSTRAINT FK_RechargeHistory_Subscribers FOREIGN KEY (SubscriberID)
        REFERENCES dbo.Subscribers(SubscriberID),
    CONSTRAINT FK_RechargeHistory_Plans FOREIGN KEY (PlanID)
        REFERENCES dbo.RechargePlans(PlanID)
);

CREATE TABLE dbo.NotificationLog
(
    NotificationID int IDENTITY(1,1) PRIMARY KEY,
    SubscriberID int NOT NULL,
    NotificationMessage nvarchar(250) NOT NULL,
    CreatedAt datetime2(0) NOT NULL CONSTRAINT DF_NotificationLog_CreatedAt DEFAULT (SYSDATETIME()),
    IsRead bit NOT NULL CONSTRAINT DF_NotificationLog_IsRead DEFAULT (0),
    CONSTRAINT FK_NotificationLog_Subscribers FOREIGN KEY (SubscriberID)
        REFERENCES dbo.Subscribers(SubscriberID)
);
GO

INSERT INTO dbo.RechargePlans (PlanID, PlanName, PlanAmount, ValidityDays, IsActive)
VALUES
(1, N'Mini 28 Days', 49.00, 28, 1),
(2, N'Value 56 Days', 99.00, 56, 1),
(3, N'Smart 84 Days', 199.00, 84, 1),
(4, N'Inactive Trial', 10.00, 7, 0);

INSERT INTO dbo.Subscribers
    (SubscriberID, SubscriberName, MobileNumber, SubscriberType, Balance, ValidUntil)
VALUES
(1, N'Arun Kumar',  '9000000001', 'Prepaid',  25.00, DATEADD(DAY, 10, CONVERT(date, GETDATE()))),
(2, N'Priya Sharma','9000000002', 'Prepaid',  75.00, DATEADD(DAY, 20, CONVERT(date, GETDATE()))),
(3, N'Rahul Raj',   '9000000003', 'Prepaid',  10.00, DATEADD(DAY,  5, CONVERT(date, GETDATE()))),
(4, N'Meena Devi',  '9000000004', 'Postpaid', 15.00, DATEADD(DAY, 15, CONVERT(date, GETDATE()))),
(5, N'Karthik',     '9000000005', 'Prepaid',  45.00, DATEADD(DAY,  2, CONVERT(date, GETDATE())));

-- Seed existing recharge history for the last-five-recharges function.
INSERT INTO dbo.RechargeHistory
    (SubscriberID, PlanID, RechargeAmount, RechargeDate, NewBalance, NewValidUntil)
VALUES
(1, 1, 49.00, DATEADD(DAY,-120,SYSDATETIME()), 49.00, DATEADD(DAY,-92,CONVERT(date,GETDATE()))),
(1, 2, 99.00, DATEADD(DAY,-80,SYSDATETIME()), 99.00, DATEADD(DAY,-24,CONVERT(date,GETDATE()))),
(1, 1, 49.00, DATEADD(DAY,-20,SYSDATETIME()), 25.00, DATEADD(DAY,8,CONVERT(date,GETDATE()))),
(2, 2, 99.00, DATEADD(DAY,-40,SYSDATETIME()), 75.00, DATEADD(DAY,16,CONVERT(date,GETDATE()))),
(3, 1, 49.00, DATEADD(DAY,-10,SYSDATETIME()), 10.00, DATEADD(DAY,18,CONVERT(date,GETDATE()))),
(5, 1, 49.00, DATEADD(DAY,-25,SYSDATETIME()), 45.00, DATEADD(DAY,3,CONVERT(date,GETDATE())));

SELECT * FROM dbo.RechargePlans;
SELECT * FROM dbo.Subscribers;
SELECT * FROM dbo.RechargeHistory ORDER BY RechargeID;
GO
