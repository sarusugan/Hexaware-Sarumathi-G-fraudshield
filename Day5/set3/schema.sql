-- DAY 5 - SET 3 - TASK 2
-- HOSPITAL PATIENT RECORDS
-- Microsoft SQL Server 2025

IF DB_ID(N'HospitalRecordsDB') IS NULL
    CREATE DATABASE HospitalRecordsDB;
GO

USE HospitalRecordsDB;
GO

-- 1. PATIENT TABLE
CREATE TABLE dbo.Patient
(
    PatientID INT IDENTITY(1,1)
        CONSTRAINT PK_Patient PRIMARY KEY,
    PatientName NVARCHAR(100) NOT NULL,
    Address NVARCHAR(250) NOT NULL
);
GO

-- 2. DEPARTMENT TABLE
CREATE TABLE dbo.Department
(
    DepartmentID INT IDENTITY(1,1)
        CONSTRAINT PK_Department PRIMARY KEY,
    DepartmentName NVARCHAR(100) NOT NULL
        CONSTRAINT UQ_Department_Name UNIQUE
);
GO

-- 3. DOCTOR TABLE
CREATE TABLE dbo.Doctor
(
    DoctorID INT IDENTITY(1,1)
        CONSTRAINT PK_Doctor PRIMARY KEY,
    DoctorName NVARCHAR(100) NOT NULL,
    DepartmentID INT NOT NULL,

    CONSTRAINT FK_Doctor_Department
        FOREIGN KEY (DepartmentID)
        REFERENCES dbo.Department(DepartmentID)
        ON UPDATE CASCADE
        ON DELETE NO ACTION
);
GO

-- 4. VISIT TABLE
CREATE TABLE dbo.Visit
(
    VisitID INT IDENTITY(1,1)
        CONSTRAINT PK_Visit PRIMARY KEY,

    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    VisitDate DATE NOT NULL,
    Diagnosis NVARCHAR(250) NOT NULL,
    Prescription NVARCHAR(500) NULL,

    Status NVARCHAR(20) NOT NULL
        CONSTRAINT DF_Visit_Status DEFAULT (N'Open'),

    CONSTRAINT CK_Visit_ValidDate
        CHECK
        (
            VisitDate >= '19000101'
            AND VisitDate <= '21001231'
        ),

    CONSTRAINT CK_Visit_Status
        CHECK
        (
            Status IN (N'Open', N'Closed', N'Cancelled')
        ),

    CONSTRAINT FK_Visit_Patient
        FOREIGN KEY (PatientID)
        REFERENCES dbo.Patient(PatientID)
        ON UPDATE CASCADE
        ON DELETE NO ACTION,

    CONSTRAINT FK_Visit_Doctor
        FOREIGN KEY (DoctorID)
        REFERENCES dbo.Doctor(DoctorID)
        ON UPDATE CASCADE
        ON DELETE NO ACTION
);
GO

-- 5. BILLING TABLE
CREATE TABLE dbo.Billing
(
    BillingID INT IDENTITY(1,1)
        CONSTRAINT PK_Billing PRIMARY KEY,

    VisitID INT NOT NULL
        CONSTRAINT UQ_Billing_VisitID UNIQUE,

    BillAmount DECIMAL(12,2) NOT NULL,

    CONSTRAINT CK_Billing_BillAmount
        CHECK (BillAmount >= 0),

    CONSTRAINT FK_Billing_Visit
        FOREIGN KEY (VisitID)
        REFERENCES dbo.Visit(VisitID)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
GO

-- VERIFY TABLES
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
GO